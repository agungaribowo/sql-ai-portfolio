"""Synthetic Indonesian sentiment corpus: 300 examples, generated labels, no human claims."""
import json, random
from pathlib import Path
ROOT=Path(__file__).parent
TOPICS=["pengiriman paket","aplikasi kasir","layanan pelanggan","pesanan makanan","jadwal servis","pemesanan tiket","proses pembayaran","kualitas produk","kelas daring","layanan internet"]
CONTEXTS=["hari ini","kemarin","minggu lalu","pagi tadi","sore tadi","pada kunjungan pertama","setelah mencoba lagi","saat jam sibuk","pada akhir pekan","dalam percobaan terakhir"]
TEMPLATES={
 "positive":["Saya puas dengan {topic} {context}.","{Topic} {context} berjalan lancar, sangat membantu.","Terima kasih, {topic} {context} sesuai harapan.","{Topic} {context} terasa jauh lebih mudah dan menyenangkan.","Saya senang karena {topic} {context} memuaskan."],
 "negative":["Saya kecewa dengan {topic} {context}.","{Topic} {context} bermasalah dan membuang waktu.","Sayang sekali, {topic} {context} jauh dari harapan.","Saya tidak puas karena {topic} {context} berantakan.","Pengalaman {topic} {context} membuat saya kesal."],
 "neutral":["Saya mencatat informasi tentang {topic} {context}.","{Topic} {context} tercatat dalam sistem.","Saya menerima pemberitahuan mengenai {topic} {context}.","Ada pembaruan status {topic} {context}.","Informasi {topic} {context} tersedia di halaman utama."]
}
def build():
    examples=[]
    for label,templates in TEMPLATES.items():
        for i,topic in enumerate(TOPICS):
            for j,context in enumerate(CONTEXTS):
                text=templates[(i+j)%len(templates)].format(topic=topic,Topic=topic.capitalize(),context=context)
                examples.append({"text":text,"label":label})
    random.Random(47).shuffle(examples)
    tasks=[{"data":{"sample_id":f"ID-{i:03}","text":x["text"]}} for i,x in enumerate(examples,1)]
    gold={t["data"]["sample_id"]:x["label"] for t,x in zip(tasks,examples)}
    clean=[{**t,"annotations":[{"result":[{"from_name":"sentiment","to_name":"text","type":"choices","value":{"choices":[gold[t["data"]["sample_id"]]]}}]}]} for t in tasks]
    # Systematic seeded defects, not actual annotator output.
    export=json.loads(json.dumps(clean))
    export.pop(0) # missing task
    export.append(json.loads(json.dumps(export[0]))) # duplicate
    export[1]["annotations"]=[] # missing judgment
    export[2]["annotations"][0]["result"][0]["value"]["choices"]=["unknown"] # invalid label
    export[3]["annotations"][0]["result"][0]["value"]["choices"]=["positive","negative"] # multiple
    export[4]["annotations"][0]["result"][0]["value"]["choices"]=[{"positive":"negative","negative":"neutral","neutral":"positive"}[gold[export[4]["data"]["sample_id"]]]] # gold mismatch
    export[5]["data"]["text"]="Text modified during export." # text mismatch
    (ROOT/"tasks.json").write_text(json.dumps(tasks,indent=2,ensure_ascii=False),encoding="utf-8")
    (ROOT/"gold.json").write_text(json.dumps(gold,indent=2),encoding="utf-8")
    (ROOT/"clean_export.json").write_text(json.dumps(clean,indent=2,ensure_ascii=False),encoding="utf-8")
    (ROOT/"noisy_export.json").write_text(json.dumps(export,indent=2,ensure_ascii=False),encoding="utf-8")
    print("Created",len(tasks),"synthetic examples, balanced across three labels")
if __name__=="__main__": build()
