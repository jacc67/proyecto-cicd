from app import app


def test_hola_route():
    client = app.test_client()
    response = client.get("/")
    assert response.status_code == 200
    assert "¡Servidor html con Flask desplegado en docker!".encode("utf-8") in response.data
