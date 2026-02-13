# Todo REST API – Ruby on Rails 7

## Περιγραφή

Η παρούσα εργασία υλοποιεί ένα REST API για διαχείριση λίστας εκκρεμοτήτων (Todo List)  
με χρήση Ruby on Rails (API mode).

Κάθε χρήστης μπορεί να δημιουργεί Todo λίστες και κάθε Todo περιέχει επιμέρους  
στοιχεία (Todo Items).

Η εφαρμογή περιλαμβάνει:

- JWT Authentication (Signup / Login / Logout)
- Authorization (κάθε χρήστης βλέπει μόνο τα δικά του δεδομένα)
- Πλήρες CRUD για Todos
- Πλήρες CRUD για Todo Items (nested resources)
- Test Driven Development (RSpec request specs)
- Τεκμηρίωση API με OpenAPI / Swagger (rswag)

---

## Τεχνολογίες

- Ruby 3.2
- Rails 7.1 (API mode)
- SQLite
- RSpec
- JWT
- Rswag (OpenAPI / Swagger)

---

## Εγκατάσταση

```bash
bundle install
rails db:migrate
```

## Εκκίνηση Server

```bash
rails s
```

Η εφαρμογή τρέχει στο:

```
http://localhost:3000
```

---

## Swagger – Εγχειρίδιο Χρήσης API

Για να δημιουργηθεί το Swagger documentation:

```bash
RAILS_ENV=test rails rswag:specs:swaggerize
```

Στη συνέχεια:

```
http://localhost:3000/api-docs
```

Εκεί εμφανίζονται όλα τα endpoints με δυνατότητα δοκιμής (Try it out).

---

## Εκτέλεση Tests

```bash
bundle exec rspec
```

---

## Δοκιμή με httpie (ενδεικτικά)

### Signup

```bash
http POST :3000/signup name=Test email=test@test.com password=123456
```

### Login

```bash
http POST :3000/auth/login email=test@test.com password=123456
```

### Δημιουργία Todo

```bash
http POST :3000/todos title="My Todo" "Authorization:Bearer TOKEN"
```

---

## Endpoints

### Authentication

```
POST /signup
POST /auth/login
GET /auth/logout
```

### Todos

```
GET /todos
POST /todos
GET /todos/:id
PUT /todos/:id
DELETE /todos/:id
```

### Todo Items

```
POST /todos/:id/items
GET /todos/:id/items/:iid
PUT /todos/:id/items/:iid
DELETE /todos/:id/items/:iid
```

---

## Ασφάλεια

Η εφαρμογή χρησιμοποιεί JWT (JSON Web Tokens).

Κάθε προστατευμένο endpoint απαιτεί:

```
Authorization: Bearer <token>
```

Η εξουσιοδότηση (authorization) διασφαλίζει ότι κάθε χρήστης έχει πρόσβαση  
μόνο στα δικά του Todos και Items.

---

## Ακαδημαϊκό Έτος

2025 – 2026
