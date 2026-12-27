import sys, unittest, json, importlib.util, xml.etree.ElementTree as ET
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path); mod=importlib.util.module_from_spec(spec); spec.loader.exec_module(mod); return mod
class PortfolioTests(unittest.TestCase):
    def test_sql_references(self):
        m=load("sqlbuild",ROOT/"sql-response-evaluation/build.py")
        ts=m.tasks(); self.assertEqual(len(ts),100); self.assertEqual(len(set(x["id"] for x in ts)),100)
        con=m.sqlite_fixture()
        for t in ts:
            self.assertEqual([list(r) for r in con.execute(t["reference_sql"])],t["expected_rows"],t["id"])
    def test_result_scorer(self):
        m=load("score",ROOT/"sql-response-evaluation/score.py")
        tasks=[{"id":"A","family":"test","expected_rows":[[1],[2]]},{"id":"B","family":"test","expected_rows":[[3]]},{"id":"C","family":"test","expected_rows":[[4]]}]
        self.assertEqual(m.score(tasks,[{"id":"A","rows":[[2],[1]]},{"id":"B","rows":[[3]]}])["status_counts"],{"ordering_error":1,"correct":1,"missing":1})
        with self.assertRaises(ValueError): m.score(tasks,[{"id":"A"},{"id":"A"}])
    def test_qc(self):
        p=ROOT/"annotation-quality-control"; m=load("qc",p/"qc.py")
        get=lambda n:json.loads((p/n).read_text())
        tasks,gold=get("tasks.json"),get("gold.json")
        self.assertEqual(len(tasks),300)
        self.assertEqual(len({t["data"]["text"] for t in tasks}),300)
        self.assertEqual({l:list(gold.values()).count(l) for l in m.LABELS},{l:100 for l in m.LABELS})
        clean=m.validate(tasks,gold,get("clean_export.json"))
        self.assertEqual(clean["clean_source_ids"],300); self.assertEqual(clean["issue_counts"],{})
        noisy=m.validate(tasks,gold,get("noisy_export.json"))
        self.assertEqual(noisy["clean_source_ids"],293)
        self.assertEqual(noisy["issue_counts"],{k:1 for k in ["missing_task","duplicate_task","annotation_count","invalid_label","label_cardinality","gold_mismatch","text_mismatch"]})
    def test_configs_parse(self):
        for p in ROOT.glob("*/label_studio.xml"):
            self.assertEqual(ET.parse(p).getroot().tag,"View")
    def test_tuning_cases(self):
        m=load("cases",ROOT/"oracle-sql-performance-tuning/cases.py")
        self.assertEqual(len(m.CASES),10); self.assertEqual(len(set(a[0] for a in m.CASES)),10)
        self.assertTrue(all(b!=c for _,b,c in m.CASES))
if __name__=="__main__": unittest.main()
