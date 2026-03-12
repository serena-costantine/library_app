import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/api_service.dart';
import 'cart_screen.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final ApiService apiService = ApiService();
  late Future<List<Book>> _booksFuture;
  List<Book> allBooks = [];
  String _searchQuery = '';
  String? _selectedCategory;

  final List<String> categories = [
    'Cookbooks',
    'Art',
    'Sciences',
    'Politics',
  ];

  Map<Book, int> cart = {};

  @override
  void initState() {
    super.initState();
    _booksFuture = apiService.getBooks();
    _booksFuture.then((books) => allBooks = books);
  }

  void addToCart(Book book) {
    setState(() {
      if (cart.containsKey(book)) {
        cart[book] = cart[book]! + 1;
      } else {
        cart[book] = 1;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${book.title} added to cart!')),
      );
    });
  }

  List<Book> get filteredBooks {
    var books = allBooks;
    if (_selectedCategory != null) {
      books = books
          .where((b) =>
              b.genre.trim().toLowerCase() ==
              _selectedCategory!.toLowerCase())
          .toList();
    }
    if (_searchQuery.isNotEmpty) {
      books = books
          .where((b) => b.title.toLowerCase().contains(_searchQuery))
          .toList();
    }
    return books;
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.brown.shade700,
        title: const Text(
          'Library',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Book>>(
        future: _booksFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final books = filteredBooks;

          return Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    // Search bar
                    Expanded(
                      flex: 6,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search books...',
                            prefixIcon: const Icon(Icons.search,
                                color: Colors.brown),
                            border: InputBorder.none,
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onChanged: (query) {
                            setState(() {
                              _searchQuery = query.toLowerCase();
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Cart Icon
                    IconButton(
                      icon: const Icon(Icons.shopping_cart,
                          color: Colors.brown, size: 30),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CartScreen(cart: cart),
                          ),
                        );
                      },
                    ),
                    // Logout Icon
                    IconButton(
                      icon: const Icon(Icons.logout,
                          color: Colors.brown, size: 30),
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                    ),
                  ],
                ),
              ),

              // Category chips
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length + 1,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) {
                    final category =
                        index == 0 ? null : categories[index - 1];
                    final isSelected = _selectedCategory == category;

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: ChoiceChip(
                        label: Text(category ?? 'All'),
                        selected: isSelected ||
                            (category == null && _selectedCategory == null),
                        selectedColor: Colors.brown.shade700,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Colors.brown.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                        backgroundColor: Colors.brown.shade100,
                        onSelected: (_) {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),

              // Books List
              Expanded(
                child: books.isEmpty
                    ? const Center(
                        child: Text(
                          'No books found',
                          style: TextStyle(fontSize: 18),
                        ),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          children: categories.map((category) {
                            final categoryBooks = books
                                .where((b) =>
                                    b.genre.trim().toLowerCase() ==
                                    category.toLowerCase())
                                .toList();

                            if (categoryBooks.isEmpty) return const SizedBox();

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Text(
                                      category,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 300,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: categoryBooks.length,
                                      itemBuilder: (context, index) {
                                        final book = categoryBooks[index];
                                        return Container(
                                          width: 150,
                                          margin: EdgeInsets.only(
                                            left: index == 0 ? 16 : 8,
                                            right: index ==
                                                    categoryBooks.length - 1
                                                ? 16
                                                : 8,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: book.coverUrl != null
                                                      ? Image.asset(
                                                          book.coverUrl!,
                                                          fit: BoxFit.cover,
                                                          width: double.infinity,
                                                        )
                                                      : Container(
                                                          color: Colors
                                                              .grey.shade300,
                                                          child: const Icon(
                                                            Icons.book,
                                                            size: 40,
                                                            color: Colors.black54,
                                                          ),
                                                        ),
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              Text(
                                                book.title,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                    fontWeight: FontWeight.bold),
                                              ),
                                              Text(
                                                '\$${book.price.toStringAsFixed(2)}',
                                                style: const TextStyle(
                                                    color: Colors.brown,
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              const SizedBox(height: 4),
                                              SizedBox(
                                                width: double.infinity,
                                                child: ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.brown.shade700,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                  ),
                                                  onPressed: () =>
                                                      addToCart(book),
                                                  child:
                                                      const Text("Add to Cart"),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
