import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 5',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

// ---------------------------------------------------------------------
// HOME SCREEN with Drawer (Task 5) + Toast button (Task 6)
// Drawer pattern follows the lecture's Drawer slide (DrawerHeader +
// ListTiles with leading icons), adapted to the lab's required options:
// Home, Profile, Settings, Logout.
// ---------------------------------------------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _showSnackBar(String option) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('You selected: $option')),
    );
  }

  // Toast pattern follows the lecture's Toast Notification slide exactly:
  // Fluttertoast.showToast with LENGTH_SHORT, ToastGravity.BOTTOM,
  // red background, yellow text. (RaisedButton from the lecture slide is
  // deprecated/removed in current Flutter, so ElevatedButton is used
  // instead to trigger it.)
  void _showToast() {
    Fluttertoast.showToast(
      msg: "Hello, Flutter!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.red,
      textColor: Colors.yellow,
      fontSize: 16.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab Work 5')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Lab 5 Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Home');
              },
            ),
            ListTile(
              leading: const Icon(Icons.account_box),
              title: const Text('Profile'),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Profile');
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Settings');
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar('Logout');
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.tab),
              title: const Text('Task 1: TabBar Demo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TabBarScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Task 2: ListView Demo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ListViewScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.grid_view),
              title: const Text('Task 3: GridView Demo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GridViewScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.credit_card),
              title: const Text('Task 4: Cards Demo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CardsScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to Lab 5',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text('Open the Drawer (top-left icon) to navigate.'),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: _showToast,
              child: const Text('Show Toast'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------
// TASK 1: TabBar with two tabs.
// Follows lecture slide 4's pattern: DefaultTabController + a
// createTabBar() helper building Tab(child: Row([Icon, SizedBox, Text]))
// with isScrollable: true. Per the lab brief, Tab 1 holds a ListView of
// five items and Tab 2 holds a GridView of images (lecture slide 4 used
// plain Center(Text(...)) tabs instead; here that body content is swapped
// for the lab's required ListView/GridView).
// ---------------------------------------------------------------------
class TabBarScreen extends StatelessWidget {
  const TabBarScreen({super.key});

  static const List<Map<String, dynamic>> _tabs = [
    {'icon': Icons.list, 'text': 'List'},
    {'icon': Icons.image, 'text': 'Images'},
  ];

  TabBar _createTabBar() {
    return TabBar(
      isScrollable: true,
      tabs: _tabs
          .map(
            (t) => Tab(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(t['icon'] as IconData),
                  const SizedBox(width: 5),
                  Text(t['text'] as String),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Task 1: TabBar Example'),
          bottom: _createTabBar(),
        ),
        body: TabBarView(
          children: [
            // Tab 1: ListView of 5 items
            ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text('Item ${index + 1}'),
                  subtitle: Text('Description for item ${index + 1}'),
                );
              },
            ),
            // Tab 2: GridView of images
            GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    'https://picsum.photos/seed/$index/300/300',
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------
// TASK 2: ListView with 10 items (title + subtitle).
// Follows lecture slide 5's pattern: ListTile with `leading: Icon(...)`
// and `title: Text(...)`. The lab requires a subtitle on each item and
// 10 items (lecture example had 5 items with no subtitle), so those two
// fields are added here.
// ---------------------------------------------------------------------
class ListViewScreen extends StatelessWidget {
  const ListViewScreen({super.key});

  static const List<IconData> _icons = [
    Icons.map,
    Icons.photo_album,
    Icons.phone,
    Icons.contacts,
    Icons.settings,
    Icons.email,
    Icons.alarm,
    Icons.camera,
    Icons.music_note,
    Icons.favorite,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task 2: ListView')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(_icons[index]),
            title: Text('Title ${index + 1}'),
            subtitle: Text('Subtitle for item ${index + 1}'),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------
// TASK 3: GridView with 6+ colored containers showing a number.
// Follows lecture slide 6's pattern exactly: GridView.extent with
// maxCrossAxisExtent, Container children with padding/color/Text. The
// lab requires a number inside each container, so each Text shows its
// index instead of the lecture's word labels (First, Second, ...).
// ---------------------------------------------------------------------
class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  static const List<Color> _colors = [
    Colors.yellow,
    Colors.blue,
    Colors.blue,
    Colors.yellow,
    Colors.yellow,
    Colors.blue,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task 3: GridView')),
      body: GridView.extent(
        primary: false,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        maxCrossAxisExtent: 200.0,
        children: List.generate(_colors.length, (index) {
          return Container(
            padding: const EdgeInsets.all(8),
            color: _colors[index],
            alignment: Alignment.center,
            child: Text(
              '${index + 1}',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ---------------------------------------------------------------------
// TASK 4: Card widgets with image, title, description.
// Follows lecture slide 7's pattern: rounded Card (RoundedRectangleBorder,
// elevation) containing a ListTile with leading icon, title, and
// subtitle. The lab requires multiple cards each with an image, title,
// and description, so the lecture's single fixed-size music card is
// turned into a scrollable list of cards, each with a network image
// added above the ListTile.
// ---------------------------------------------------------------------
class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  static const List<Map<String, String>> _items = [
    {
      'title': 'Mountain View',
      'desc': 'A beautiful view of mountains during sunrise.',
    },
    {
      'title': 'City Lights',
      'desc': 'The city skyline glowing at night.',
    },
    {
      'title': 'Forest Path',
      'desc': 'A quiet trail winding through a green forest.',
    },
    {
      'title': 'Ocean Waves',
      'desc': 'Waves crashing gently on a sandy shore.',
    },
    {
      'title': 'Desert Dunes',
      'desc': 'Golden sand dunes stretching to the horizon.',
    },
    {
      'title': 'Snowy Peaks',
      'desc': 'Snow-capped peaks under a clear blue sky.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task 4: Cards')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _items.length,
        itemBuilder: (context, index) {
          final item = _items[index];
          return Card(
            elevation: 10,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(15.0),
                  ),
                  child: Image.network(
                    'https://picsum.photos/seed/card$index/600/300',
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.photo, size: 36),
                  title: Text(
                    item['title']!,
                    style: const TextStyle(fontSize: 20),
                  ),
                  subtitle: Text(
                    item['desc']!,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}