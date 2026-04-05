import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/shared_cards.dart';
import '../../widgets/filter_bottom_sheet.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _hasSearched = false;

  @override
  void initState() {
    super.initState();
    _searchController.text = 'Danang, Vietnam';
    _hasSearched = true;
    _searchController.addListener(() {
      setState(() {});
    });
  }

  void _performSearch(String query) {
    if (query.isNotEmpty) {
      setState(() {
        _hasSearched = true;
      });
      FocusScope.of(context).unfocus(); // Dismiss keyboard
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppTheme.textPrimaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.borderLightColor),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onSubmitted: _performSearch,
                            textInputAction: TextInputAction.search,
                            decoration: const InputDecoration(
                              hintText: 'Where you want to guide',
                              hintStyle: TextStyle(
                                color: AppTheme.textSecondaryColor,
                                fontSize: 14,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              isDense: true,
                            ),
                          ),
                        ),
                        if (_searchController.text.isNotEmpty)
                          IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(
                              Icons.cancel,
                              color: AppTheme.textSecondaryColor,
                              size: 18,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _hasSearched = false;
                              });
                            },
                          ),
                      ],
                    ),
                  ),
                ),
                if (_hasSearched) ...[
                  const SizedBox(width: 12),
                  InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => const FilterBottomSheet(),
                      );
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.borderLightColor),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.filter_list,
                        color: AppTheme.textSecondaryColor,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: _hasSearched
                ? _buildSearchResults()
                : _buildPopularDestinations(),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularDestinations() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Popular destinations',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildLocationTag('Danang, Vietnam'),
              _buildLocationTag('Ho Chi Minh, Vietnam'),
              _buildLocationTag('Venice, Italy'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLocationTag(String title) {
    return GestureDetector(
      onTap: () {
        _searchController.text = title;
        _performSearch(title);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.borderLightColor),
        ),
        child: Text(
          title,
          style: const TextStyle(
            color: AppTheme.textPrimaryColor,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Finding a Guide', 'SEE MORE'),
            const SizedBox(height: 12),
            SharedCards.buildFindingGuideItem(
              'Yoo Jin',
              'Korea',
              'Jan 30, 2020',
              'Danang, Vietnam',
              'assets/images/yoojin.png',
            ),
            SharedCards.buildFindingGuideItem(
              'Jon Mark',
              'Spain',
              'Jan 30, 2020',
              'Danang, Vietnam',
              'assets/images/jonmark.png',
            ),
            SharedCards.buildFindingGuideItem(
              'Lynd Nguyen',
              'US',
              'Jan 30, 2020',
              'Danang, Vietnam',
              'assets/images/lynd nguyen.png',
            ),
            SharedCards.buildFindingGuideItem(
              'Patrick',
              'Italy',
              'Jan 30, 2020',
              'Danang, Vietnam',
              'assets/images/patrick.png',
            ),
            const SizedBox(height: 32),
            _buildSectionHeader('Tours in Danang', 'SEE MORE'),
            const SizedBox(height: 12),
            SharedCards.buildTourItem(
              'Da Nang - Ba Na - Hoi An',
              '3 days',
              '\$400.00',
              'assets/images/sunrise.png',
            ),
            SharedCards.buildTourItem(
              'Melbourne - Sydney',
              '3 days',
              '\$600.00',
              'assets/images/sydney.png',
            ),
            SharedCards.buildTourItem(
              'Hanoi - Ha Long Bay',
              '3 days',
              '\$300.00',
              'assets/images/halongbay.png',
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String actionText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimaryColor,
          ),
        ),
        Text(
          actionText,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
