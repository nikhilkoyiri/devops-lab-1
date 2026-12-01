from flask import Flask, jsonify

app = Flask(__name__)

def add(a: int, b: int) -> int:
    return a + b

@app.route("/")
def index():
    return jsonify({
        "service": "Lab 1 CI/CD Demo App",
        "status": "deployed",
        "version": "1.0.0"
    })

@app.route("/health")
def health():
    return jsonify({"status": "UP"}), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
