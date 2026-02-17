# Todo API -- RESTful Υπηρεσία Διαχείρισης Εκκρεμοτήτων

Πανεπιστήμιο Πειραιώς\
Απαλλακτική εργασία στο μάθημα «Υπηρεσιοστρεφές Λογισμικό»
------------------------------------------------------------------------

## Περιγραφή

Το Todo API αποτελεί μια RESTful υπηρεσία διαχείρισης λίστας
εκκρεμοτήτων (Todo Lists) και των επιμέρους στοιχείων τους (Todo Items).

Η εφαρμογή υλοποιήθηκε με Ruby on Rails και ακολουθεί τις αρχές της REST
αρχιτεκτονικής. Παρέχει λειτουργίες δημιουργίας, προβολής, ενημέρωσης
και διαγραφής δεδομένων μέσω HTTP αιτημάτων, με χρήση JSON μορφής
ανταλλαγής δεδομένων.

Η αυθεντικοποίηση των χρηστών πραγματοποιείται μέσω JSON Web Token
(JWT).

------------------------------------------------------------------------

## Τεχνολογίες

-   Ruby on Rails
-   SQLite3
-   RSpec
-   Rswag (Swagger / OpenAPI Documentation)
-   JWT Authentication
-   HTTPie (για δοκιμές μέσω γραμμής εντολών)

------------------------------------------------------------------------

## Εγκατάσταση και Εκτέλεση

### Απαιτήσεις

-   Ubuntu ή αντίστοιχο περιβάλλον
-   Ruby
-   Rails
-   SQLite3
-   Bundler

### Βήματα Εκτέλεσης

1.  Κλωνοποίηση αποθετηρίου:

    git clone https://github.com/manolispap21/todo_api.git

2.  Μετάβαση στον φάκελο:

    cd todo_api

3.  Εγκατάσταση εξαρτήσεων:

    bundle install

4.  Δημιουργία και ενημέρωση βάσης:

    rails db:create\
    rails db:migrate

5.  Εκκίνηση server:

    rails server

6.  Πρόσβαση στο API:

    http://localhost:3000

7.  Πρόσβαση στο Swagger UI:

    http://localhost:3000/api-docs

------------------------------------------------------------------------

## Authentication

Το API υποστηρίζει:

-   POST /signup
-   POST /auth/login
-   GET /auth/logout

Μετά την επιτυχή σύνδεση, επιστρέφεται JWT token.\
Το token αποστέλλεται στα protected endpoints μέσω του HTTP header:

Authorization: Bearer `<token>`{=html}

------------------------------------------------------------------------

## Endpoints -- Todo Lists

-   GET /todos\
    Επιστρέφει όλα τα todos του authenticated χρήστη.

-   POST /todos\
    Δημιουργεί νέο todo.

-   GET /todos/{id}\
    Επιστρέφει συγκεκριμένο todo.

-   PUT /todos/{id}\
    Ενημερώνει todo.

-   DELETE /todos/{id}\
    Διαγράφει todo και τα αντίστοιχα items.

Κάθε todo περιλαμβάνει: - id - title - user_id - created_at - updated_at

------------------------------------------------------------------------

## Endpoints -- Todo Items

-   POST /todos/{id}/items\
    Δημιουργεί νέο item σε συγκεκριμένο todo.

-   GET /todos/{id}/items/{item_id}\
    Επιστρέφει συγκεκριμένο item.

-   PUT /todos/{id}/items/{item_id}\
    Ενημερώνει item.

-   DELETE /todos/{id}/items/{item_id}\
    Διαγράφει item.

Κάθε item περιλαμβάνει: - id - name - todo_id - done (boolean) -
created_at - updated_at

Όλα τα παραπάνω endpoints απαιτούν έγκυρο JWT token.

------------------------------------------------------------------------

## Testing

Η ανάπτυξη του API συνοδεύεται από αυτοματοποιημένα tests (RSpec) τα
οποία:

-   Ελέγχουν τη λειτουργία των endpoints
-   Επαληθεύουν τα HTTP status codes
-   Παράγουν αυτόματα το Swagger documentation μέσω Rswag

Εκτέλεση tests:

bundle exec rspec

------------------------------------------------------------------------

## Έλεγχος μέσω HTTPie

Τα endpoints δοκιμάστηκαν και μέσω HTTPie για επιβεβαίωση της ορθής
λειτουργίας των HTTP μεθόδων και της αποστολής του JWT token.

Παράδειγμα:

http POST :3000/auth/login email=swagger@test.com password=123456

http GET :3000/todos "Authorization:Bearer `<token>`{=html}"
