from flask import Flask, request, jsonify
app = Flask(__name__)

products = [{'id': 1, 'name': 'Widget', 'price': 9.99}]

@app.route('/products', methods=['GET'])
def get_products():
    return jsonify(products)

@app.route('/products', methods=['POST'])
def add_product():
    data = request.json
    products.append({'id': len(products)+1, 'name': data['name'], 'price': data['price']})
    return jsonify({'message': 'Product added'}), 201

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)