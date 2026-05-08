const express = require('express');
const app = express();
app.use(express.json());

let posts = [
  { id: 1, title: 'Эхний нийтлэл', body: 'Агуулга нэг', userId: 1 },
  { id: 2, title: 'Хоёр дахь нийтлэл', body: 'Агуулга хоёр', userId: 1 },
];
let nextId = 3;

const users = [
  { id: 1, name: 'Батболд Дорж', username: 'batbold', email: 'batbold@example.mn' },
  { id: 2, name: 'Энхтуяа Ганбат', username: 'enkh', email: 'enkh@example.mn' },
];

const comments = [
  { id: 1, postId: 1, name: 'Сэтгэгдэл', email: 'commentor@example.mn', body: 'Сайн нийтлэл!' },
  { id: 2, postId: 1, name: 'Хоёр дахь', email: 'reader@example.mn', body: 'Баярлалаа.' },
  { id: 3, postId: 2, name: 'Гурав', email: 'user@example.mn', body: 'Маш сайн.' },
];

app.get('/posts', (req, res) => res.json(posts));

app.get('/posts/:id/comments', (req, res) => {
  const postComments = comments.filter(c => c.postId === parseInt(req.params.id));
  res.json(postComments);
});

app.get('/posts/:id', (req, res) => {
  const post = posts.find(p => p.id === parseInt(req.params.id));
  if (!post) return res.status(404).json({ error: 'Нийтлэл олдсонгүй' });
  res.json(post);
});

app.post('/posts', (req, res) => {
  const { title, body, userId } = req.body || {};
  if (!title || !body || !userId) {
    return res.status(400).json({ error: 'title, body, userId заавал байна' });
  }
  const post = { id: nextId++, title, body, userId };
  posts.push(post);
  res.status(201).json(post);
});

app.put('/posts/:id', (req, res) => {
  const idx = posts.findIndex(p => p.id === parseInt(req.params.id));
  if (idx === -1) return res.status(404).json({ error: 'Нийтлэл олдсонгүй' });
  const { title, body, userId } = req.body || {};
  if (!title || !body || !userId) return res.status(400).json({ error: 'title, body, userId заавал байна' });
  posts[idx] = { id: posts[idx].id, title, body, userId };
  res.json(posts[idx]);
});

app.delete('/posts/:id', (req, res) => {
  const idx = posts.findIndex(p => p.id === parseInt(req.params.id));
  if (idx === -1) return res.status(404).json({ error: 'Нийтлэл олдсонгүй' });
  posts.splice(idx, 1);
  res.status(200).json({ message: 'Амжилттай устгагдлаа' });
});

app.get('/users', (req, res) => res.json(users));

app.get('/users/:id', (req, res) => {
  const user = users.find(u => u.id === parseInt(req.params.id));
  if (!user) return res.status(404).json({ error: 'Хэрэглэгч олдсонгүй' });
  res.json(user);
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server running on http://localhost:${PORT}`));
module.exports = app;
