# RAG Basic - Custom Implementation

> A clean, minimal Retrieval-Augmented Generation system built from scratch to understand RAG fundamentals.

[![Python](https://img.shields.io/badge/python-3.11+-blue.svg)](https://www.python.org/downloads/)
[![Streamlit](https://img.shields.io/badge/streamlit-1.28+-red.svg)](https://streamlit.io/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

## Overview

Built a custom RAG system **from scratch** without using frameworks like LangChain. This implementation focuses on understanding core RAG mechanics:

- Custom document chunking pipeline
- Embedding generation and storage
- In-memory vector search
- Multi-LLM integration (Claude, Gemini, GPT-4)

**Why build from scratch?** To gain deep understanding of RAG fundamentals before using production frameworks. This makes it perfect for learning, experimentation, and as a base for custom implementations.

## Quick Start

```bash
# Clone repository
git clone https://github.com/sushiva/rag-basic.git
cd rag-basic

# Install dependencies
pip install -r requirements.txt

# Run application
streamlit run app.py
```

Then:
1. Select LLM provider (Claude/Gemini/OpenAI)
2. Enter API key
3. Ask questions about Apple's organizational structure

## Architecture

```
User Query
    ↓
Query Embedding (sentence-transformers)
    ↓
Cosine Similarity Search (in-memory)
    ↓
Top-3 Relevant Chunks
    ↓
Multi-LLM Generation (Claude/Gemini/GPT-4)
    ↓
Context-Grounded Answer
```

### Key Design Decisions

**In-Memory Storage**
- Perfect for small datasets (~50 chunks)
- Fast retrieval (<100ms)
- No external dependencies
- Easy to understand

**Custom Implementation**
- Full control over every step
- Transparent retrieval process
- Educational value
- Great foundation for experimentation

**Multi-LLM Support**
- Compare responses across providers
- No framework lock-in
- Consistent interface

## Results

Evaluated on 249 auto-generated questions:

| Metric | Score |
|--------|-------|
| Retrieval Accuracy | 77.9% |
| Semantic Similarity | 0.787 |
| Overall Quality | 0.647/1.0 |

*For detailed evaluation framework and metrics, see: [rag-evaluated](https://github.com/sushiva/rag-evaluated)*

## Project Structure

```
rag-basic/
├── app.py                          # Streamlit interface
├── src/
│   ├── rag_system.py              # Core RAG logic
│   └── rag_system_multimodel.py   # Multi-LLM support
├── data/
│   ├── chunks.json                # Document chunks (50)
│   └── embeddings.pkl             # Pre-computed embeddings
├── requirements.txt
└── README.md
```

## Technical Details

**Document Processing**
- Source: Apple organizational case study (HBR)
- Chunking: 500 tokens with 50-token overlap
- Output: ~50 document chunks

**Embeddings**
- Model: sentence-transformers/all-mpnet-base-v2
- Dimensions: 768
- Storage: In-memory (pickle)

**Retrieval**
- Method: Cosine similarity search
- Top-K: 3 most relevant chunks
- Speed: ~10ms for 50 chunks

**Generation**
- Claude 3.5 Sonnet, Haiku, Opus
- Gemini 2.0 Flash, 1.5 Pro
- GPT-4o, GPT-4 Turbo, GPT-3.5

## Use Cases

This basic version is ideal for:

- **Learning RAG fundamentals** - Understand each component
- **Experimentation** - Easy to modify and extend
- **Base for custom systems** - Add hybrid search, re-ranking, etc.
- **Teaching** - Clear, understandable code
- **Prototyping** - Quick iterations

## Getting API Keys

**Claude (Anthropic)** - Recommended
- Visit [console.anthropic.com](https://console.anthropic.com/)
- Free tier available

**Gemini (Google)**
- Visit [aistudio.google.com](https://aistudio.google.com/)
- Generous free tier

**OpenAI**
- Visit [platform.openai.com](https://platform.openai.com/)
- Requires payment setup

## Extending This Project

Common enhancements to try:

**Hybrid Search**
- Add BM25 for keyword matching
- Combine with semantic search

**Re-ranking**
- Add cross-encoder re-ranking
- Improve top-K selection

**Different Embeddings**
- Try OpenAI embeddings
- Test domain-specific models

**Persistent Storage**
- Migrate to ChromaDB
- Add to Pinecone

**Advanced Retrieval**
- Implement MMR (Maximum Marginal Relevance)
- Add metadata filtering

## Limitations

- Scales to ~10K chunks (RAM constraint)
- No persistence between sessions
- Single document only
- Not production-ready

For production deployment, see [rag-evaluated](https://github.com/sushiva/rag-evaluated) or consider:
- LangChain framework
- Pinecone/Weaviate vector database
- Proper evaluation framework

## Performance

| Operation | Time | Notes |
|-----------|------|-------|
| Query embedding | ~50ms | CPU-based |
| Similarity search | ~10ms | 50 vectors |
| LLM generation | 2-5s | Provider dependent |
| Total response | 3-6s | End-to-end |

## Related Projects

- [rag-evaluated](https://github.com/sushiva/rag-evaluated) - Full evaluation framework with metrics
- [rag-casestudy-v3](https://github.com/sushiva/rag-casestudy-v3) - Production version with LangChain + Pinecone

## License

MIT License - free to use for learning and commercial projects.

## Author

**Sudhir Shivaram** - Machine Learning Engineer

- Portfolio: [sushiva.github.io](https://sushiva.github.io)
- Blog: [Technical Articles](https://sushiva.github.io/sudhir-tech-blog)
- GitHub: [@sushiva](https://github.com/sushiva)

## Acknowledgments

- HBR Case Study: "How Apple Is Organized For Innovation"
- Sentence Transformers library
- Streamlit framework

---

If this helped you understand RAG systems, please star the repo!