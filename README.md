# VidGenius AI – AI Video Assistant

**Transform long-form videos into searchable, structured, and actionable knowledge using AI.**

\<p align="center">   \<a href="[https://vidgenius-ai-ai-video-assistant.onrender.com](https://vidgenius-ai-ai-video-assistant.onrender.com)">Live Demo\</a> •   \<a href="[https://github.com/Phoenix3164/VidGenius-AI-AI-Video-Assistant](https://github.com/Phoenix3164/VidGenius-AI-AI-Video-Assistant)">GitHub Repository\</a> \</p>

---

## 1. Project Overview

VidGenius AI is an AI-powered video and audio analysis application that converts long-form video and audio content into meaningful, searchable information.

The application takes a YouTube video URL or a local media file, extracts its audio, generates a transcript, and uses Large Language Models (LLMs) to understand and process the content.

Instead of manually watching an entire video or searching through lengthy transcripts, users can:

- Generate concise and structured summaries.
- Extract important action items and key decisions.
- Identify open questions and important discussion points.
- Generate meaningful titles for video content.
- Ask questions about the video using conversational AI.
- Retrieve relevant information from the transcript using Retrieval-Augmented Generation (RAG).
- Process English and Hinglish content through different speech-to-text workflows.

The project combines speech recognition, natural language processing, LLMs, vector embeddings, semantic search, and Retrieval-Augmented Generation into one application.

**Live Application:**
[https://vidgenius-ai-ai-video-assistant.onrender.com](https://vidgenius-ai-ai-video-assistant.onrender.com)

**Source Code:**
[https://github.com/Phoenix3164/VidGenius-AI-AI-Video-Assistant](https://github.com/Phoenix3164/VidGenius-AI-AI-Video-Assistant)

---

## 2. Key Features

### 2.1 YouTube Audio Extraction

- Accepts YouTube video URLs.
- Uses `yt-dlp` to extract and download audio.
- Uses FFmpeg to convert downloaded media into WAV format.
- Supports JavaScript challenge handling through Deno and yt-dlp's EJS components.
- Processes downloaded audio in manageable chunks.

### 2.2 Local Audio and Video Processing

- Supports local media file paths in the local application workflow.
- Uses Pydub and FFmpeg for audio conversion.
- Converts audio into mono-channel, 16 kHz WAV format.
- Splits lengthy audio into smaller chunks for transcription.

### 2.3 AI-Powered Speech Recognition

VidGenius AI supports two speech-to-text processing workflows:

**OpenAI Whisper**

- Uses the locally executed Whisper model.
- Supports English speech transcription.
- Uses the `small` model configuration.
- Processes audio chunks individually.

**Sarvam AI**

- Provides a separate speech recognition workflow for Hinglish content.
- Uses the Sarvam AI speech-to-text API.
- Configured with the `saaras:v2.5` model.

### 2.4 Intelligent Transcript Summarization

Uses Google Gemini through LangChain to understand and summarize the generated transcript.

The summarization workflow produces:

- Concise content summaries.
- Important discussion points.
- Main topics and concepts.
- Meaningful video titles.

### 2.5 Structured Information Extraction

The application uses an LLM-based extraction pipeline to identify useful information from transcripts.

It focuses on:

- Action Items – Tasks and actions mentioned in the discussion.
- Key Decisions – Important decisions made during the conversation.
- Open Questions – Unresolved questions and topics requiring further discussion.

This makes the application useful for meetings, educational videos, technical discussions, and presentations.

### 2.6 Retrieval-Augmented Generation (RAG)

VidGenius AI implements a RAG pipeline that allows users to ask questions about the processed video.

The system:

1. Takes the generated transcript.
2. Splits the transcript into smaller text chunks.
3. Converts text chunks into numerical vector embeddings.
4. Stores the embeddings in ChromaDB.
5. Retrieves relevant chunks when a user asks a question.
6. Passes the retrieved context to Google Gemini.
7. Generates an answer based on the available transcript context.

The retriever uses similarity search with a default top-k value of 4.

### 2.7 Conversational Question Answering

Users can interact with the processed video through natural-language questions.

Examples:

- What are the main topics discussed?
- Explain the most important concept covered in the video.
- What action items were mentioned?
- What decisions were made?
- Summarize the speaker's explanation of a particular topic.

The RAG system retrieves relevant transcript information to provide context-aware answers.

### 2.8 Interactive Streamlit Interface

The project includes a Streamlit-based user interface that brings the processing workflow together.

Users can interact with the application without manually executing each individual processing module.

### 2.9 Command-Line Interface

The project also provides a command-line execution workflow through `main.py`, allowing the processing pipeline to be executed independently of the Streamlit interface.

---

## 3. Technology Stack

| Category                    | Technologies                       |
| --------------------------- | ---------------------------------- |
| Programming Language        | Python                             |
| User Interface              | Streamlit                          |
| Speech Recognition          | OpenAI Whisper                     |
| Hinglish Speech Recognition | Sarvam AI                          |
| Large Language Model        | Google Gemini                      |
| LLM Integration             | LangChain                          |
| Audio Downloading           | yt-dlp                             |
| Audio Processing            | Pydub, FFmpeg                      |
| JavaScript Runtime          | Deno                               |
| Text Embeddings             | Hugging Face Sentence Transformers |
| Embedding Model             | all-MiniLM-L6-v2                   |
| Vector Database             | ChromaDB                           |
| Semantic Retrieval          | LangChain Retriever                |
| Text Splitting              | RecursiveCharacterTextSplitter     |
| Environment Management      | python-dotenv                      |
| Containerization            | Docker                             |
| Deployment                  | Render                             |
| Version Control             | Git and GitHub                     |

---

## 4. System Architecture

The project follows a modular architecture in which audio extraction, transcription, summarization, information extraction, and retrieval are handled by separate components.

### High-Level Architecture

```mermaid
flowchart TD
    A[User Input] --> B{Input Type}
    B -->|YouTube URL| C[yt-dlp]
    B -->|Local Media File| D[Pydub and FFmpeg]
    C --> E[Audio Conversion]
    D --> E
    E --> F[WAV Audio]
    F --> G[Audio Chunking]
    G --> H{Language Workflow}
    H -->|English| I[OpenAI Whisper]
    H -->|Hinglish| J[Sarvam AI]
    I --> K[Transcript]
    J --> K
    K --> L[Google Gemini]
    L --> M[Summary]
    L --> N[Structured Extraction]
    K --> O[Text Splitting]
    O --> P[Hugging Face Embeddings]
    P --> Q[ChromaDB]
    Q --> R[Semantic Retrieval]
    R --> S[Google Gemini]
    S --> T[Contextual Answers]
    M --> U[Streamlit Interface]
    N --> U
    T --> U
```

### Detailed Processing Workflow

**Step 1 – Input Processing**

The user provides a YouTube URL or a local media file.

**Step 2 – Audio Extraction**

For YouTube content, yt-dlp downloads the audio. For local files, Pydub and FFmpeg handle audio extraction and conversion.

**Step 3 – Audio Standardization**

The audio is converted into WAV format, with mono-channel audio and a sampling rate of 16 kHz for the conversion workflow.

**Step 4 – Audio Chunking**

Long audio files are divided into smaller chunks. The default chunk duration is 10 minutes.

Chunking helps manage long recordings and makes transcription easier to process.

**Step 5 – Speech-to-Text**

The selected speech recognition workflow generates text from the audio chunks:

- Whisper for the English workflow.
- Sarvam AI for the Hinglish workflow.

**Step 6 – LLM Processing**

The transcript is passed to Google Gemini through LangChain.

Gemini performs summarization, title generation, and structured information extraction.

**Step 7 – Embedding Generation**

The transcript is divided into smaller text segments using `RecursiveCharacterTextSplitter`.

The configured text-splitting parameters are:

- Chunk size: 500 characters.
- Chunk overlap: 50 characters.

The Hugging Face `all-MiniLM-L6-v2` model converts the text segments into vector embeddings.

**Step 8 – Vector Storage**

The generated embeddings and associated transcript documents are stored in ChromaDB.

**Step 9 – Semantic Retrieval**

When the user asks a question, the retriever searches the vector database for the most relevant transcript chunks using similarity search.

**Step 10 – Contextual Answer Generation**

The retrieved transcript context is passed to Gemini, which generates a natural-language answer.

---

## 5. Project Directory Structure

```text
VidGenius-AI-AI-Video-Assistant/
│
├── app.py
│
├── main.py
│
├── test.py
│
├── Requirements.txt
│
├── Dockerfile
│
├── .dockerignore
│
├── .gitignore
│
├── core/
│   ├── extractor.py
│   ├── rag_engine.py
│   ├── summarizer.py
│   ├── transcriber.py
│   └── vector_store.py
│
├── utils/
│   └── audio_processor.py
│
└── vector_db/
    └── Generated locally at runtime
```

Note: The `vector_db/` directory is generated locally when the application creates its vector database. It is excluded from Git tracking.

### Responsibilities of Each Module

| File                       | Responsibility                                              |
| -------------------------- | ----------------------------------------------------------- |
| `app.py`                   | Streamlit application and user interface                    |
| `main.py`                  | Command-line processing pipeline                            |
| `test.py`                  | Testing and experimentation                                 |
| `core/audio_processor.py`  | Not applicable; audio processing is handled in `utils/`     |
| `utils/audio_processor.py` | YouTube downloading, audio conversion, and chunking         |
| `core/transcriber.py`      | Speech-to-text processing using Whisper and Sarvam AI       |
| `core/summarizer.py`       | Transcript summarization and title generation using Gemini  |
| `core/extractor.py`        | Extraction of action items, decisions, and open questions   |
| `core/vector_store.py`     | Embedding generation and ChromaDB management                |
| `core/rag_engine.py`       | Retrieval-Augmented Generation and question answering       |
| `Requirements.txt`         | Python dependencies                                         |
| `Dockerfile`               | Docker image build and application startup instructions     |
| `.dockerignore`            | Excludes unnecessary files from Docker build context        |
| `.gitignore`               | Prevents sensitive and generated files from being committed |

---

## 6. Core AI and Machine Learning Concepts Used

This project combines multiple AI concepts into a practical application.

### 6.1 Automatic Speech Recognition (ASR)

Automatic Speech Recognition converts spoken language into text.

VidGenius AI uses Whisper and Sarvam AI to generate transcripts from audio.

### 6.2 Large Language Models (LLMs)

Large Language Models understand and generate human language.

Google Gemini is used for:

- Summarization.
- Title generation.
- Information extraction.
- Contextual question answering.

### 6.3 Prompt Engineering

Prompt engineering helps guide an LLM toward producing structured and relevant outputs.

The summarization and extraction modules use task-specific prompts to guide Gemini's responses.

### 6.4 Text Embeddings

Text embeddings represent text as numerical vectors.

The project uses the Hugging Face `all-MiniLM-L6-v2` model to convert transcript segments into vector representations.

### 6.5 Vector Databases

A vector database stores embeddings and supports similarity-based retrieval.

ChromaDB stores the transcript chunks and their corresponding embeddings.

### 6.6 Semantic Search

Semantic search retrieves information based on contextual meaning rather than relying only on exact keyword matching.

This allows the application to retrieve relevant transcript passages even when a user's question uses different wording.

### 6.7 Retrieval-Augmented Generation

RAG combines information retrieval with LLM-based answer generation.

Instead of relying only on the model's general knowledge, the system retrieves relevant transcript chunks and supplies them as context.

This helps make answers more relevant to the actual video content.

---

## 7. Installation and Local Setup

Follow these steps to run VidGenius AI locally.

### Prerequisites

Install the following:

- Python 3.11 or a compatible Python version.
- Git.
- FFmpeg.
- Deno.
- A Google Gemini API key.
- A Sarvam AI API key if using the Hinglish transcription workflow.

### Step 1 – Clone the Repository

```bash
git clone https://github.com/Phoenix3164/VidGenius-AI-AI-Video-Assistant.git
```

### Step 2 – Navigate to the Project

```bash
cd VidGenius-AI-AI-Video-Assistant
```

### Step 3 – Create a Virtual Environment

Using Python:

```bash
python -m venv .venv
```

Activate on Windows:

```bash
.venv\Scripts\activate
```

Activate on Linux or macOS:

```bash
source .venv/bin/activate
```

### Step 4 – Install Dependencies

```bash
python -m pip install --upgrade pip
```

```bash
pip install -r Requirements.txt
```

### Step 5 – Configure Environment Variables

Create a `.env` file in the root directory.

Add the following configuration:

```env
GOOGLE_API_KEY=your_google_gemini_api_key

WHISPER_MODEL=small

SARVAM_API_KEY=your_sarvam_api_key

SARVAM_STT_MODEL=saaras:v2.5
```

Replace the placeholder values with your actual API credentials.

**Important:** Never upload `.env` or API keys to GitHub.

### Step 6 – Run the Streamlit Application

```bash
streamlit run app.py
```

### Step 7 – Run the Command-Line Application

```bash
python main.py
```

The CLI workflow allows users to provide a YouTube URL or a supported local media file path and process it through the application pipeline.

---

## 8. Deployment Architecture – Docker and Render

VidGenius AI is deployed as a Docker-based web application on Render.

**Live Deployment:**

[https://vidgenius-ai-ai-video-assistant.onrender.com](https://vidgenius-ai-ai-video-assistant.onrender.com)

### Why Docker?

The project requires system-level dependencies and runtime configuration that should be consistent across environments.

Docker packages the application and its required dependencies into a container.

The Docker configuration handles:

- Python runtime setup.
- FFmpeg installation.
- Deno installation.
- Python dependency installation.
- Application file copying.
- Streamlit server startup.

### Docker Deployment Workflow

```mermaid
flowchart TD
    A[GitHub Repository] --> B[Render Web Service]
    B --> C[Docker Build]
    C --> D[Install FFmpeg]
    D --> E[Install Deno]
    E --> F[Install Python Dependencies]
    F --> G[Copy Application Files]
    G --> H[Start Streamlit]
    H --> I[Live Web Application]
```

### Dockerfile

The Dockerfile uses Python 3.11 Slim as the base image and installs FFmpeg, curl, unzip, build tools, and Deno before installing the Python dependencies.

The application is launched using Streamlit on the host and port provided by Render.

### Environment Variables on Render

Sensitive credentials are configured through the Render dashboard rather than being stored in the GitHub repository.

| Variable           | Purpose                         |
| ------------------ | ------------------------------- |
| `GOOGLE_API_KEY`   | Gemini API authentication       |
| `WHISPER_MODEL`    | Whisper model selection         |
| `SARVAM_API_KEY`   | Sarvam API authentication       |
| `SARVAM_STT_MODEL` | Sarvam speech recognition model |

### YouTube Cookie Authentication

YouTube may sometimes restrict automated requests from cloud-hosted servers.

For deployments where YouTube requests require authentication, yt-dlp can be configured to use a cookies file stored as a Render Secret File.

The application must be configured to read the secret file from its mounted path.

Cookies are sensitive authentication credentials and must never be committed to GitHub or exposed publicly.

### Storage Considerations

ChromaDB currently uses a local persistence directory named `vector_db`.

Render's default container filesystem is not guaranteed to persist across restarts and redeployments. A persistent disk may be needed if vector database data must survive those events.

---

## 9. Important Dependencies

| Library / Tool             | Purpose                               |
| -------------------------- | ------------------------------------- |
| `yt-dlp`                   | Downloading YouTube audio             |
| `pydub`                    | Audio manipulation and conversion     |
| `ffmpeg`                   | Audio extraction and encoding         |
| `openai-whisper`           | Speech transcription                  |
| `torch`                    | Deep learning backend used by Whisper |
| `torchaudio`               | Audio-related PyTorch functionality   |
| `deep-translator`          | Translation functionality             |
| `langchain`                | LLM application orchestration         |
| `langchain-google-genai`   | Google Gemini integration             |
| `langchain-chroma`         | LangChain integration with ChromaDB   |
| `langchain-text-splitters` | Transcript splitting                  |
| `langchain-huggingface`    | Hugging Face embedding integration    |
| `sentence-transformers`    | Text embedding model support          |
| `chromadb`                 | Vector database                       |
| `streamlit`                | Web application interface             |
| `python-dotenv`            | Environment variable management       |
| `numpy`                    | Numerical operations                  |
| `tqdm`                     | Progress monitoring                   |

The exact dependency versions and additional packages are maintained in `Requirements.txt`.

---

## 10. Example Use Cases

### Education and Learning

- Summarize lengthy educational lectures.
- Extract important concepts from tutorials.
- Ask questions about recorded lessons.
- Quickly revise the content of long videos.

### Business Meetings

- Generate meeting summaries.
- Identify action items.
- Extract important decisions.
- Highlight unresolved questions.

### Technical Content Analysis

- Understand lengthy technical discussions.
- Extract important implementation details.
- Search for specific concepts in recorded tutorials.
- Retrieve relevant explanations through conversational queries.

### Content Research

- Analyse long-form YouTube content.
- Generate structured notes.
- Identify major discussion topics.
- Search video transcripts using natural language.

---

## 11. Current Limitations and Considerations

- Transcription performance depends on audio quality, language, and speech clarity.
- Whisper runs locally and requires sufficient CPU, memory, and processing time.
- Large audio files require additional processing time.
- Gemini and Sarvam API usage is subject to their respective service limits and availability.
- YouTube may restrict automated downloads, including requests from cloud hosting providers.
- YouTube cookies, when required, may expire and need to be refreshed.
- The local file-path workflow cannot directly access a visitor's personal computer when the application runs on Render. Hosted local-file processing requires an upload mechanism.
- ChromaDB persistence on Render depends on the configured storage.
- LLM-generated summaries and answers should be checked against the original content for important decisions.

---

## 12. Future Improvements

Potential improvements include:

- Direct media file uploads through the Streamlit interface.
- Support for additional languages and transcription providers.
- Improved transcript timestamp handling.
- Speaker identification and diarization.
- Downloadable PDF and TXT summaries.
- Exportable meeting minutes and action-item reports.
- Improved session management and isolated vector collections.
- Persistent cloud storage for processed transcripts.
- Better error handling and progress tracking.
- More advanced semantic retrieval and reranking.
- User authentication and individual workspaces.
- Background processing for lengthy videos.

---

## 13. Security and Configuration

The project uses API keys for external AI services.

Follow these security practices:

1. Store API keys in environment variables.
2. Keep `.env` excluded from Git.
3. Store deployment credentials using Render's environment and secret-file facilities.
4. Never publish YouTube cookies.
5. Avoid logging authentication credentials.
6. Regenerate credentials if they are accidentally exposed.

---

## 14. How to Explain This Project in an Interview

**Short Project Explanation:**

"VidGenius AI is an AI-powered video assistant that converts long-form YouTube videos and audio content into structured, searchable information.

I developed the application using Python and Streamlit. For audio extraction, I used yt-dlp and FFmpeg, followed by audio chunking and speech recognition using OpenAI Whisper and Sarvam AI.

For intelligent content processing, I integrated Google Gemini through LangChain to generate summaries, extract action items, identify key decisions, and answer questions.

I also implemented a Retrieval-Augmented Generation pipeline using Hugging Face sentence-transformer embeddings and ChromaDB. The transcript is divided into smaller chunks, converted into vector embeddings, and retrieved through semantic similarity search when users ask questions.

Finally, I containerized the application using Docker and deployed it on Render."

### Technical Interview Topics Covered by This Project

An interviewer can explore the following concepts through this implementation:

- Python modular programming.
- Audio processing and file conversion.
- Automatic Speech Recognition.
- Whisper model integration.
- API integration.
- LLM integration using LangChain.
- Prompt engineering.
- Text chunking and overlap.
- Sentence-transformer embeddings.
- Vector databases.
- Semantic similarity search.
- Retrieval-Augmented Generation.
- Docker containerization.
- Environment variable management.
- Cloud deployment.

---

## 15. Project Information for AI Assistants and Code Reviewers

This section is intended to help AI coding assistants, technical reviewers, and developers understand the project's implementation.

When analysing this repository, use the actual source code as the authoritative reference.

### Project Identity

- **Name:** VidGenius AI – AI Video Assistant
- **Type:** AI / Generative AI Application
- **Primary Language:** Python
- **Interface:** Streamlit
- **LLM Provider:** Google Gemini
- **Speech Recognition:** OpenAI Whisper and Sarvam AI
- **Vector Database:** ChromaDB
- **Embeddings:** Hugging Face Sentence Transformers
- **Deployment:** Docker on Render

### Important Implementation Details

- `app.py` is the Streamlit application entry point.
- `main.py` is the command-line entry point.
- `utils/audio_processor.py` handles YouTube audio downloading, audio conversion, and chunk creation.
- `core/transcriber.py` handles speech recognition.
- `core/summarizer.py` handles transcript summarization and title generation.
- `core/extractor.py` handles structured information extraction.
- `core/vector_store.py` creates and loads the ChromaDB vector store.
- `core/rag_engine.py` handles transcript retrieval and contextual question answering.
- Gemini is integrated through LangChain.
- The embedding model is `all-MiniLM-L6-v2`.
- The ChromaDB collection is configured as `meeting_transcript`.
- The default retrieval count is 4.
- Transcript vectorization uses a 500-character chunk size and 50-character overlap.
- Audio chunking defaults to 10-minute segments.
- The application uses Docker and Render for deployment.

### Instructions for AI Assistants

When explaining or modifying this project:

1. First inspect the repository structure and relevant source files.
2. Explain the actual implementation rather than assuming features from this README.
3. Distinguish between Whisper transcription and Sarvam transcription workflows.
4. Explain how Gemini, LangChain, Hugging Face embeddings, and ChromaDB interact.
5. Clearly distinguish speech-to-text transcription from transcript summarization.
6. Explain the RAG pipeline step by step, including chunking, embeddings, storage, retrieval, and answer generation.
7. Preserve the existing modular architecture when suggesting code changes.
8. Avoid inventing features that are not implemented.
9. Never expose or request actual API keys, cookies, or other credentials.
10. When proposing deployment changes, consider Docker, FFmpeg, Deno, environment variables, memory, and persistent storage.

---

## 16. Author

**Yash Kunjir**

GitHub: [https://github.com/Phoenix3164](https://github.com/Phoenix3164)

Project: VidGenius AI – AI Video Assistant

---

## 17. Conclusion

VidGenius AI demonstrates how multiple AI technologies can be integrated into a practical end-to-end application.

By combining speech recognition, Large Language Models, prompt engineering, vector embeddings, semantic retrieval, and Retrieval-Augmented Generation, the project transforms unstructured audio and video content into information that users can summarize, explore, and query conversationally.

The project also demonstrates practical experience with modular Python development, third-party AI integrations, Docker containerization, and cloud deployment.

**Explore the live application:**
[https://vidgenius-ai-ai-video-assistant.onrender.com](https://vidgenius-ai-ai-video-assistant.onrender.com)

**Explore the source code:**
[https://github.com/Phoenix3164/VidGenius-AI-AI-Video-Assistant](https://github.com/Phoenix3164/VidGenius-AI-AI-Video-Assistant)

---

*Built with Python, Generative AI, and a focus on making long-form content easier to understand.*
