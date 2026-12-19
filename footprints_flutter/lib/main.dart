
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'client.dart';

const green = Color(0xFF245C48);
const background = Color(0xFFF8F7F2);
const demoUserId = 'footprints_demo_user';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const FootprintsApp());
}

class FootprintsApp extends StatelessWidget {
  const FootprintsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Footprints',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(seedColor: green),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  late Future<List<dynamic>> placesFuture;

  @override
  void initState() {
    super.initState();
    placesFuture = client.place.getPlaces();
  }

  void refreshPlaces() {
    setState(() {
      placesFuture = client.place.getPlaces();
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHome(),
      buildExplore(),
      const DiscoveriesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: background,
        title: const Row(
          children: [
            Icon(Icons.explore, color: green, size: 28),
            SizedBox(width: 8),
            Text(
              'Footprints',
              style: TextStyle(
                color: green,
                fontWeight: FontWeight.bold,
                fontSize: 23,
              ),
            ),
          ],
        ),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Discoveries',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget buildHome() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hello, Explorer! 👋',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: Color(0xFF243B32),
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Discover the stories hidden around you.',
            style: TextStyle(fontSize: 15, color: Colors.black54),
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [green, Color(0xFF43836A)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.location_on,
                    color: Colors.white, size: 30),
                const SizedBox(height: 12),
                const Text(
                  'Your next discovery awaits',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Explore places, unlock local stories, '
                  'and connect with the history around you.',
                  style: TextStyle(color: Colors.white70, height: 1.5),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () {
                    setState(() => selectedIndex = 1);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: green,
                  ),
                  icon: const Icon(Icons.map_outlined),
                  label: const Text('Explore Map'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Explore places',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Color(0xFF243B32),
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Discover the history behind familiar places.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 16),
          FutureBuilder<List<dynamic>>(
            future: placesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return const Text(
                  'Places are temporarily unavailable. '
                  'Please try again later.',
                );
              }

              final places = snapshot.data ?? [];

              if (places.isEmpty) {
                return const Text('No places added yet.');
              }

              return Column(
                children: places.map<Widget>((place) {
                  return PlaceCard(
                    name: place.name,
                    category: place.category,
                    description: place.description,
                    onTap: () => openPlace(place),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget buildExplore() {
    return FutureBuilder<List<dynamic>>(
      future: placesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(child: Text('Could not load the map places.'));
        }

        final places = snapshot.data ?? [];

        if (places.isEmpty) {
          return const Center(child: Text('No places available yet.'));
        }

        return FlutterMap(
          options: const MapOptions(
            initialCenter: LatLng(17.3850, 78.4867),
            initialZoom: 12,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.footprints.app',
            ),
            MarkerLayer(
              markers: places.map<Marker>((place) {
                return Marker(
                  point: LatLng(place.latitude, place.longitude),
                  width: 55,
                  height: 65,
                  child: GestureDetector(
                    onTap: () => openPlace(place),
                    child: const Icon(
                      Icons.location_on,
                      color: green,
                      size: 45,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }

  void openPlace(dynamic place) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlaceDetailsScreen(place: place),
      ),
    );
  }
}

class PlaceCard extends StatelessWidget {
  final String name;
  final String category;
  final String description;
  final VoidCallback onTap;

  const PlaceCard({
    super.key,
    required this.name,
    required this.category,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 13),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: const Icon(
          Icons.account_balance,
          color: Color(0xFFB87945),
          size: 40,
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text('$category\n$description'),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class PlaceDetailsScreen extends StatefulWidget {
  final dynamic place;

  const PlaceDetailsScreen({super.key, required this.place});

  @override
  State<PlaceDetailsScreen> createState() => _PlaceDetailsScreenState();
}

class _PlaceDetailsScreenState extends State<PlaceDetailsScreen> {
  late Future<List<dynamic>> storiesFuture;
  bool unlocking = false;

  @override
  void initState() {
    super.initState();
    storiesFuture = client.story.getStoriesForPlace(widget.place.id!);
  }

  Future<void> unlockPlace() async {
    setState(() => unlocking = true);

    try {
      final serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        throw Exception('Please enable your device location.');
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('Location permission was not granted.');
      }

      final position = await Geolocator.getCurrentPosition();

      final unlocked = await client.discovery.unlockPlace(
        demoUserId,
        widget.place.id!,
        position.latitude,
        position.longitude,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            unlocked
                ? 'Discovery unlocked! 🎉'
                : 'You are too far away. Visit the location to unlock it.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not unlock: $error')),
      );
    } finally {
      if (mounted) setState(() => unlocking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;

    return Scaffold(
      appBar: AppBar(title: Text(place.name)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.account_balance,
            size: 75,
            color: Color(0xFFB87945),
          ),
          const SizedBox(height: 15),
          Text(
            place.name,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: green,
            ),
          ),
          const SizedBox(height: 8),
          Text(place.description),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: unlocking ? null : unlockPlace,
            icon: const Icon(Icons.location_on),
            label: Text(unlocking ? 'Checking location...' : 'Unlock this place'),
          ),
          const SizedBox(height: 25),
          const Text(
            'Stories from this place',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          FutureBuilder<List<dynamic>>(
            future: storiesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }

              if (snapshot.hasError) {
                return const Text('Could not load stories.');
              }

              final stories = snapshot.data ?? [];

              if (stories.isEmpty) {
                return const Text('No approved stories available yet.');
              }

              return Column(
                children: stories.map<Widget>((story) {
                  return Card(
                    color: Colors.white,
                    child: ExpansionTile(
                      leading: const Icon(Icons.auto_stories, color: green),
                      title: Text(
                        story.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(story.content),
                              const SizedBox(height: 12),
                              Text(
                                'Source: ${story.source}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class DiscoveriesScreen extends StatelessWidget {
  const DiscoveriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: client.discovery.getDiscoveries(demoUserId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(child: Text('Could not load discoveries.'));
        }

        final discoveries = snapshot.data ?? [];

        if (discoveries.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_stories, size: 55, color: green),
                SizedBox(height: 12),
                Text(
                  'Your discoveries will appear here.',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: discoveries.length,
          itemBuilder: (context, index) {
            final discovery = discoveries[index];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.bookmark, color: green),
                title: Text('Place ID: ${discovery.placeId}'),
                subtitle: Text('Unlocked: ${discovery.unlockedAt}'),
              ),
            );
          },
        );
      },
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 38,
            backgroundColor: Color(0xFFE9EFE9),
            child: Icon(Icons.person, size: 42, color: green),
          ),
          SizedBox(height: 12),
          Text(
            'Explorer Profile',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text('Your Footprints journey starts here.'),
        ],
      ),
    );
  }
}
