from flask import Flask, render_template, request
from datetime import datetime, timedelta
import random

app = Flask(__name__)

def get_current_date():
    """Get the current date"""
    return datetime.now()

def get_year_week_from_date(date_obj):
    """Get year and ISO week number from a date"""
    iso = date_obj.isocalendar()
    return iso[0], iso[1]

def generate_lottery_numbers(date_str=None):
    """Generate lottery numbers based on the given or current date"""
    if date_str:
        try:
            lottery_date = datetime.strptime(date_str, '%Y-%m-%d')
        except ValueError:
            lottery_date = get_current_date()
    else:
        lottery_date = get_current_date()

    year, week = get_year_week_from_date(lottery_date)
    seed = int(f"{year}{week:02d}")
    random.seed(seed)

    # Generate 7 unique numbers between 1-40
    main_numbers = random.sample(range(1, 41), 7)
    main_numbers.sort()

    # Generate 1 extra number from 1-40 (can be duplicate)
    extra_number = random.randint(1, 40)

    # Generate 1 plus number between 1-30
    plus_number = random.randint(1, 30)

    return {
        'main_numbers': main_numbers,
        'extra_number': extra_number,
        'plus_number': plus_number,
        'seed': seed,
        'year': year,
        'week': week,
        'date': lottery_date.strftime('%Y-%m-%d'),
        'date_display': lottery_date.strftime('%d.%m.%Y')
    }

@app.route('/')
def index():
    # Get date from query parameters or use current date
    date_str = request.args.get('date')

    lottery_data = generate_lottery_numbers(date_str)
    return render_template('index.html', **lottery_data)

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
