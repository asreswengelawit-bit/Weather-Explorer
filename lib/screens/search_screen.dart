import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/weather_providers.dart';
import '../widgets/city_tile.dart';
import '../widgets/error_view.dart';
import 'weather_screen.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final searchController = TextEditingController();

  Timer? debounce;
  String query = '';
  bool waiting = false;

  void onSearchChanged(String value) {
    debounce?.cancel();

    final text = value.trim();

    setState(() {
      query = '';
      waiting = text.length >= 2;
    });

    if (text.length < 2) return;

    debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;

      setState(() {
        query = text;
        waiting = false;
      });
    });
  }

  @override
  void dispose() {
    debounce?.cancel();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search cities')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Enter city name',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    onSearchChanged('');
                  },
                ),
              ),
              onChanged: onSearchChanged,
            ),
          ),
          Expanded(
            child: waiting
                ? const Center(child: CircularProgressIndicator())
                : query.isEmpty
                ? const Center(child: Text('Enter at least 2 characters'))
                : buildResults(),
          ),
        ],
      ),
    );
  }

  Widget buildResults() {
    final results = ref.watch(citySearchProvider(query));

    return results.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => ErrorView(
        message: 'Could not search cities. Check your connection.',
        onRetry: () {
          ref.invalidate(citySearchProvider(query));
        },
      ),
      data: (cities) {
        if (cities.isEmpty) {
          return const Center(child: Text('No cities found'));
        }

        return ListView.separated(
          itemCount: cities.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, index) {
            final city = cities[index];

            return CityTile(
              city: city,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => WeatherScreen(city: city)),
                );
              },
            );
          },
        );
      },
    );
  }
}
