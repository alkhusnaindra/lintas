import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedFilterIndex = 0;
  final List<String> _filters = [
    'All',
    'Politics',
    'Sport',
    'Education',
    'Game',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Sample news data
  final List<Map<String, String>> _allNews = [
    {
      'category': 'Politics',
      'title': 'The "poor" are getting richer?',
      'imageUrl': 'https://picsum.photos/seed/politics/200/200',
      'time': '12 min ago',
    },
    {
      'category': 'Politics',
      'title': 'New policy on economic growth announced',
      'imageUrl': 'https://picsum.photos/seed/politics2/200/200',
      'time': '1 hour ago',
    },
    {
      'category': 'Sport',
      'title': 'Ronaldo is back to Manchester United',
      'imageUrl': 'https://picsum.photos/seed/sport/200/200',
      'time': '4 hours ago',
    },
    {
      'category': 'Sport',
      'title': 'Champions League final preview',
      'imageUrl': 'https://picsum.photos/seed/sport2/200/200',
      'time': '6 hours ago',
    },
    {
      'category': 'Education',
      'title': 'School is opening soon',
      'imageUrl': 'https://picsum.photos/seed/school/200/200',
      'time': '1 day ago',
    },
    {
      'category': 'Education',
      'title': 'New curriculum for 2026 released',
      'imageUrl': 'https://picsum.photos/seed/education/200/200',
      'time': '2 days ago',
    },
    {
      'category': 'Game',
      'title': 'New gaming console announced',
      'imageUrl': 'https://picsum.photos/seed/game/200/200',
      'time': '3 hours ago',
    },
    {
      'category': 'Game',
      'title': 'E-sports tournament breaks viewership records',
      'imageUrl': 'https://picsum.photos/seed/game2/200/200',
      'time': '8 hours ago',
    },
  ];

  List<Widget> _getFilteredResults() {
    final selectedFilter = _filters[_selectedFilterIndex];

    // If "All" is selected, show all news
    if (selectedFilter == 'All') {
      return _allNews.map((news) {
        return _SearchResultItem(
          category: news['category']!,
          title: news['title']!,
          imageUrl: news['imageUrl']!,
          time: news['time']!,
        );
      }).toList();
    }

    // Otherwise, filter by selected category
    final filteredNews = _allNews.where((news) {
      return news['category'] == selectedFilter;
    }).toList();

    return filteredNews.map((news) {
      return _SearchResultItem(
        category: news['category']!,
        title: news['title']!,
        imageUrl: news['imageUrl']!,
        time: news['time']!,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Search Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Discover',
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'News from all over the world',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey[800]
                          : Colors.grey[100],
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: Colors.grey),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'Search for news...',
                              hintStyle: GoogleFonts.poppins(
                                color: Colors.grey,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF3A44),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.tune,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Filter Pills
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: List.generate(_filters.length, (index) {
                  return _FilterPill(
                    text: _filters[index],
                    isSelected: _selectedFilterIndex == index,
                    onTap: () {
                      setState(() {
                        _selectedFilterIndex = index;
                      });
                    },
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),

            // Results List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  ..._getFilteredResults(),
                  const SizedBox(height: 80), // Bottom padding
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback? onTap;

  const _FilterPill({required this.text, this.isSelected = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF3A44) : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          border: isSelected ? null : Border.all(color: Colors.grey.shade300),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: isSelected
                ? Colors.white
                : Theme.of(context).textTheme.bodyLarge?.color,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _SearchResultItem extends StatelessWidget {
  final String category;
  final String title;
  final String imageUrl;
  final String time;

  const _SearchResultItem({
    required this.category,
    required this.title,
    required this.imageUrl,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/news-detail'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                imageUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category,
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        time,
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
