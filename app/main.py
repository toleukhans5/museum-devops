import os
from flask import Flask, request, redirect, url_for, render_template_string
from app.database import db
from app.models import Exhibit
from sqlalchemy import text

app = Flask(__name__)

app.config['SQLALCHEMY_DATABASE_URI'] = os.getenv(
    'DATABASE_URL',
    'postgresql+psycopg2://museum_user:MuseumPass123@db:5432/museum_db'
)
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False

db.init_app(app)

HTML = '''
<!DOCTYPE html>
<html lang="kk">
<head>
    <meta charset="UTF-8">
    <title>Университет мұражайы</title>
    <style>
        body { font-family: Arial; margin: 40px; background: #f4f4f4; }
        h1 { color: #263b55; }
        form, table { background: white; padding: 20px; margin-bottom: 20px; }
        input, select { padding: 8px; margin: 5px; }
        button { padding: 9px 15px; background: #263b55; color: white; border: 0; }
        table { width: 100%; border-collapse: collapse; }
        td, th { padding: 10px; border: 1px solid #ddd; text-align: left; }
    </style>
</head>
<body>
    <h1>Университет мұражайының экспонаттарын есепке алу жүйесі</h1>

    <h2>Жаңа экспонат қосу</h2>
    <form method="POST" action="/add">
        <input name="name" placeholder="Экспонат атауы" required>
        <input name="category" placeholder="Санаты" required>
        <input name="inventory_number" placeholder="Инвентарлық нөмір" required>
        <input name="hall" placeholder="Зал" required>
        <select name="condition">
            <option>Жақсы</option>
            <option>Қанағаттанарлық</option>
            <option>Жөндеуді қажет етеді</option>
        </select>
        <input name="description" placeholder="Сипаттамасы">
        <button type="submit">Қосу</button>
    </form>

    <h2>Экспонаттар тізімі</h2>
    <form method="GET" action="/">
        <input name="search" placeholder="Экспонатты іздеу">
        <button type="submit">Іздеу</button>
    </form>

    <table>
        <tr>
            <th>ID</th><th>Атауы</th><th>Санаты</th>
            <th>Инвентарлық нөмір</th><th>Жағдайы</th><th>Залы</th>
        </tr>
        {% for item in exhibits %}
        <tr>
            <td>{{ item.id }}</td>
            <td>{{ item.name }}</td>
            <td>{{ item.category }}</td>
            <td>{{ item.inventory_number }}</td>
            <td>{{ item.condition }}</td>
            <td>{{ item.hall }}</td>
        </tr>
        {% endfor %}
    </table>
</body>
</html>
'''

@app.route('/')
def index():
    search = request.args.get('search', '')
    query = Exhibit.query

    if search:
        query = query.filter(Exhibit.name.ilike(f'%{search}%'))

    exhibits = query.order_by(Exhibit.id.desc()).all()
    return render_template_string(HTML, exhibits=exhibits)

@app.route('/add', methods=['POST'])
def add_exhibit():
    exhibit = Exhibit(
        name=request.form['name'],
        category=request.form['category'],
        inventory_number=request.form['inventory_number'],
        hall=request.form['hall'],
        condition=request.form['condition'],
        description=request.form.get('description', '')
    )

    db.session.add(exhibit)
    db.session.commit()
    return redirect(url_for('index'))

@app.route('/health')
def health():
    try:
        db.session.execute(text('SELECT 1'))
        return {'status': 'healthy', 'database': 'connected'}, 200
    except Exception:
        return {'status': 'unhealthy', 'database': 'disconnected'}, 503

if __name__ == '__main__':
    with app.app_context():
        db.create_all()

    app.run(host='0.0.0.0', port=5000)



