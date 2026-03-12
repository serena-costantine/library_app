import '../models/book.dart';

class ApiService {
  Future<List<Book>> getBooks() async {
    return [
      Book(
        id: '1',
        title: 'Mocktails Hour',
        genre: 'Cookbooks',
        pages: 150,
        price: 20.0,
        available: true,
        coverUrl: 'assets/cookbooks1.png',
      ),
      Book(
        id: '2',
        title: 'Asian Cooking',
        genre: 'Cookbooks',
        pages: 120,
        price: 15.0,
        available: true,
        coverUrl: 'assets/cookbooks2.png',
      ),
      Book(
        id: '3',
        title: 'French Cuisine',
        genre: 'Cookbooks',
        pages: 180,
        price: 25.0,
        available: true,
        coverUrl: 'assets/cookbooks3.png',
      ),

      Book(
        id: '4',
        title: 'Raphael\'s Artistry',
        genre: 'Art',
        pages: 200,
        price: 30.0,
        available: true,
        coverUrl: 'assets/art1.png',
      ),
      Book(
        id: '5',
        title: 'Photography 101',
        genre: 'Art',
        pages: 180,
        price: 35.0,
        available: true,
        coverUrl: 'assets/art2.png',
      ),
      Book(
        id: '6',
        title: 'Sculpture Guide',
        genre: 'Art',
        pages: 220,
        price: 40.0,
        available: true,
        coverUrl: 'assets/art3.png',
      ),

      Book(
        id: '7',
        title: 'Physics Basics',
        genre: 'Sciences',
        pages: 300,
        price: 50.0,
        available: true,
        coverUrl: 'assets/sciences1.png',
      ),
      Book(
        id: '8',
        title: 'Biology 101',
        genre: 'Sciences',
        pages: 280,
        price: 45.0,
        available: true,
        coverUrl: 'assets/sciences2.png',
      ),
      Book(
        id: '9',
        title: 'Chemistry Guide',
        genre: 'Sciences',
        pages: 320,
        price: 55.0,
        available: true,
        coverUrl: 'assets/sciences3.png',
      ),

      // Politics
      Book(
        id: '10',
        title: 'Global Politics',
        genre: 'Politics',
        pages: 400,
        price: 60.0,
        available: true,
        coverUrl: 'assets/politics1.png',
      ),
      Book(
        id: '11',
        title: 'Political Theories',
        genre: 'Politics',
        pages: 350,
        price: 50.0,
        available: true,
        coverUrl: 'assets/politics2.png',
      ),
      Book(
        id: '12',
        title: 'History of Democracy',
        genre: 'Politics',
        pages: 300,
        price: 45.0,
        available: true,
        coverUrl: 'assets/politics3.png',
      ),
    ];
  }
}
