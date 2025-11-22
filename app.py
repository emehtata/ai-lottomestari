from flask import Flask, render_template
from datetime import datetime
import random

app = Flask(__name__)

def get_week_number():
    """Get the current ISO week number"""
    return datetime.now().isocalendar()[1]

def generate_lottery_numbers():
    """Generate lottery numbers based on the current week number"""
    week = get_week_number()
    random.seed(week)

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
        'week': week
    }

@app.route('/')
def index():
    lottery_data = generate_lottery_numbers()
    return render_template('index.html', **lottery_data)

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
