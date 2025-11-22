# AI Lottomestari 🎰

A Flask web application that generates lottery numbers based on the current week number.

## Features

- Generates 7 unique main numbers (1-40)
- Generates 1 extra number (1-40)
- Generates 1 plus number (1-30)
- Uses current ISO week number as random seed for consistent results per week

## Installation

1. Install dependencies using the virtual environment:
```bash
make install
```

Or manually:
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Running the Application

Using Make (recommended):
```bash
make run
```

Or manually (after activating .venv):
```bash
source .venv/bin/activate
python app.py
```

The application will start on `http://localhost:5000`

## Development Commands

- `make install` - Create .venv and install dependencies
- `make run` - Run the application
- `make dev` - Run in development mode
- `make activate` - Show activation command
- `make clean-all` - Remove .venv and clean cache

## How it Works

The application uses Python's `random` module with the current ISO week number as the seed. This ensures that the same numbers are generated throughout the same week, creating a deterministic but weekly-changing lottery number set.
