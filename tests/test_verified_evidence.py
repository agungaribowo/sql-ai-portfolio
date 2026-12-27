"""Verify integrity of captured evidence, not a rerun of Oracle or Label Studio."""
import unittest,json,importlib.util
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def read(p):return json.loads(p.read_text(encoding='utf-8'))
def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
class VerifiedEvidence(unittest.TestCase):
    def test_oracle_reference_evidence(self):
        p=ROOT/'sql-response-evaluation';e=p/'evidence/2026-12-27'
        tasks=read(p/'benchmark.json'); actual=read(e/'oracle-actual-results.json')
        report=load('score_evidence',p/'score.py').score(tasks,actual)
        self.assertEqual(report['status_counts'],{'correct':100})
        self.assertEqual(sum(len(t['rows']) for t in actual),720)
        self.assertEqual(report,read(e/'reference-verification.json'))
        original={t['data']['task_id']:t['data'] for t in read(p/'label_studio_tasks.json')}
        exported=read(e/'label-studio-export-sanitized.json')
        self.assertEqual(len(exported),100)
        self.assertEqual(original,{t['data']['task_id']:t['data'] for t in exported})
        self.assertTrue(all(not t['annotations'] for t in exported))
    def test_live_label_studio_qc_evidence(self):
        p=ROOT/'annotation-quality-control';e=p/'evidence/2026-12-27'
        qc=load('qc_evidence',p/'qc.py')
        report=qc.validate(read(p/'tasks.json'),read(p/'gold.json'),read(e/'label-studio-export-sanitized.json'))
        self.assertEqual(report['clean_source_ids'],300)
        self.assertEqual(report['issue_counts'],{})
        self.assertEqual(report,read(e/'live-qc-report.json'))
if __name__=='__main__':unittest.main()
