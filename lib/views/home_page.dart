import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/game_card.dart';
import '../widgets/shimmer_loading.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String query = "";

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = Provider.of<GameProvider>(context, listen: false);
      provider.fetchGames("");
      provider.fetchGenres();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GameProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("🎮 Game Info")),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search game...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (val) async {
                query = val;
                await provider.fetchGames(query);
              },
            ),
          ),
          // Category Buttons
          SizedBox(
            height: 60,
            child: provider.isLoadingGenres
                ? Center(child: CircularProgressIndicator())
                : ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    children: [
                      // All Button
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.0),
                        child: ElevatedButton(
                          onPressed: () {
                            provider.clearGenreFilter();
                            provider.fetchGames("");
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: provider.selectedGenre == null
                                ? Colors.blue
                                : Colors.grey,
                          ),
                          child: Text(
                            "All",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      // Genre Buttons
                      ...provider.genres.map((genre) {
                        final genreId = genre['id'].toString();
                        final genreName = genre['name'] ?? 'Unknown';
                        final isSelected = provider.selectedGenre == genreId;

                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.0),
                          child: ElevatedButton(
                            onPressed: () {
                              provider.fetchGamesByGenre(genreId);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isSelected
                                  ? Colors.blue
                                  : Colors.grey,
                            ),
                            child: Text(
                              genreName,
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
          ),
          // Games Grid
          Expanded(
            child: provider.isLoading
                ? ShimmerLoading()
                : provider.error.isNotEmpty
                ? Center(child: Text(provider.error))
                : provider.games.isEmpty
                ? Center(child: Text("No games found"))
                : GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemCount: provider.games.length,
                    itemBuilder: (context, index) {
                      return GameCard(game: provider.games[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
