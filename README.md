# Marketing Production Pipeline

Automated video processing pipeline for social media content creation with AI-powered transcription.

## Features

- **AI Transcription**: Automatic subtitle generation using Whisper AI
- **Multi-format Export**: Generates 9:16 (vertical), 1:1 (square), and 16:9 (standard) formats
- **Brand Integration**: Automatic logo overlay support
- **Subtitle Burning**: Hardcoded subtitles with customizable styling

## Setup

1. Install system dependencies:
```bash
sudo apt update && sudo apt install -y ffmpeg
```

2. Create virtual environment and install Python packages:
```bash
python3 -m venv venv
source venv/bin/activate
pip install faster-whisper ctranslate2
```

## Usage

1. Place your MP4 video files in the project directory
2. (Optional) Add `logo.png` for branding overlay
3. Run the pipeline:
```bash
./pipeline.sh
```

## Output Files

For each input video `video.mp4`, the pipeline generates:
- `video.srt` - Subtitle file
- `video_9_16.mp4` - Vertical format (1080x1920)
- `video_1_1.mp4` - Square format (1080x1080)
- `video_16_9.mp4` - Standard format (optimized)
- `video_branded.mp4` - Intermediate file with subtitles and logo

## Integration with Social Media Campaign

This repository is designed to integrate with the [social-media-campaign](https://github.com/shawn-kelly/social-media-campaig) repository by providing processed video content in multiple formats ready for distribution.

## Scripts

- `transcribe.py` - AI-powered transcription script
- `pipeline.sh` - Main processing pipeline

## Requirements

- Python 3.8+
- ffmpeg
- faster-whisper
- ctranslate2
