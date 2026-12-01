
import pytest
from app.main import app
from app.database import db

@pytest.fixture
def client():
    app.config['TESTING'] = True

    with app.app_context():
        db.create_all()

        with app.test_client() as client:
            yield client

        db.session.remove()
        db.drop_all()


def test_home_page(client):
    response = client.get('/')
    assert response.status_code == 200


def test_health_page(client):
    response = client.get('/health')
    assert response.status_code == 200
