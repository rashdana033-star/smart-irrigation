nano index.html
mkdir templates && mv index.html templates/
nano server.py
cat > server.py << 'EOF'
from flask import Flask, request, jsonify, render_template
from datetime import datetime

app = Flask(__name__)
readings = []

@app.route('/data', methods=['POST'])
def receive_data():
    data = request.get_json()
    data['time'] = datetime.now().strftime("%H:%M:%S")
    temp = data.get('temperature', 25)
    gdd = max(0, temp - 10)
    data['gdd'] = round(gdd, 2)
    readings.append(data)
    return jsonify({"status": "ok", "gdd": gdd})

@app.route('/readings', methods=['GET'])
def get_readings():
    return jsonify(readings)

@app.route('/')
def home():
    return render_template('index.html')

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
EOF

python server.py
pkill -f server.py
python server.py
