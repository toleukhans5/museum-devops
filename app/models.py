from app.database import db

class Exhibit(db.Model):
    __tablename__ = 'exhibits'

    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(150), nullable=False)
    category = db.Column(db.String(100), nullable=False)
    description = db.Column(db.Text)
    condition = db.Column(db.String(50), nullable=False)
    hall = db.Column(db.String(100), nullable=False)
    inventory_number = db.Column(db.String(50), unique=True, nullable=False)
