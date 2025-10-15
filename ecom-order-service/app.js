const express = require('express');
const app = express();
app.use(express.json());

const orders = [{ id: 1, product: 'Widget', quantity: 2 }];

app.get('/orders', (req, res) => res.json(orders));

app.post('/orders', (req, res) => {
  const { product, quantity } = req.body;
  orders.push({ id: orders.length + 1, product, quantity });
  res.status(201).json({ message: 'Order placed' });
});

app.listen(4000, () => console.log('Order Service running on 4000'));