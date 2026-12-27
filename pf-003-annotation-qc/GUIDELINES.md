# Annotation guidelines

Label the author's expressed sentiment about the service/product, not your own judgment:
- **positive:** satisfaction, gratitude or explicit favorable evaluation.
- **negative:** dissatisfaction, complaint or explicit unfavorable evaluation.
- **neutral:** factual statements without a clear evaluation.

Single-label classification. Negation changes meaning (e.g., "tidak puas" is negative). Mixed sentiment: choose the clearly dominant overall evaluation; if balanced or context is insufficient, mark neutral and explain in a review note outside this simple classification config. Do not infer emotion from topic alone. Treat quotations according to what the author actually endorses. Escalate ambiguous sarcasm or irony during calibration.

The generated corpus uses straightforward template phrases to establish known labels and test QC. It is not representative of real conversational Indonesian. For production use, add independently written ambiguous cases, human double labeling, adjudication and agreement statistics; do not treat generated gold labels as human consensus.
