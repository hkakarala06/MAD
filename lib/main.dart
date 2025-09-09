import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tabs Demo - Assignment',
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 4, // <-- changed to 4 tabs
        child: _TabsNonScrollableDemo(),
      ),
    );
  }
}

class _TabsNonScrollableDemo extends StatefulWidget {
  @override
  __TabsNonScrollableDemoState createState() => __TabsNonScrollableDemoState();
}

class __TabsNonScrollableDemoState extends State<_TabsNonScrollableDemo>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late TabController _tabController;

  final RestorableInt tabIndex = RestorableInt(0);

  @override
  String get restorationId => 'tab_non_scrollable_demo';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    // ensure controller exists before setting index (it is initialized in initState)
    if (_tabController.index != tabIndex.value) {
      _tabController.index = tabIndex.value;
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: 0,
      length: 4, // <-- make sure this matches DefaultTabController length
      vsync: this,
    );
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          tabIndex.value = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // defined tab labels (4 tabs)
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: [for (final tab in tabs) Tab(text: tab)],
        ),
      ),

      // FloatingActionButton to show a bottom sheet; docked to BottomAppBar
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (_) => Container(
              height: 180,
              padding: EdgeInsets.all(16),
              child: Center(child: Text('This is a bottom sheet (FAB).')),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Bottom App Bar
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              tooltip: 'Tab 1',
              icon: Icon(Icons.home),
              onPressed: () => _tabController.animateTo(0),
            ),
            IconButton(
              tooltip: 'Tab 2',
              icon: Icon(Icons.image),
              onPressed: () => _tabController.animateTo(1),
            ),
            SizedBox(width: 48), // space for the FAB
            IconButton(
              tooltip: 'Tab 3',
              icon: Icon(Icons.touch_app),
              onPressed: () => _tabController.animateTo(2),
            ),
            IconButton(
              tooltip: 'Tab 4',
              icon: Icon(Icons.list),
              onPressed: () => _tabController.animateTo(3),
            ),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          // TAB 1 - Text Widget + AlertDialog
          Container(
            color: Colors.lightBlue.shade50, // page color for Tab 1
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Welcome to Tab 1',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: Text('Alert'),
                          content: Text('This is an AlertDialog in Tab 1.'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(ctx).pop(),
                              child: Text('OK'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text('Show Alert'),
                  ),
                ],
              ),
            ),
          ),

          // TAB 2 - Image Widget + Text Inputs
          Container(
            color: Colors.green.shade50, // page color for Tab 2
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    'Tab 2 - Image & Inputs',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 12),
                  // network image example
                  Center(
                    child: Image.network(
                      'https://picsum.photos/200', // placeholder image (https)
                      width: 150,
                      height: 150,
                    ),
                  ),
                  SizedBox(height: 12),
                  // input fields
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                ],
              ),
            ),
          ),

          // TAB 3 - Button widget showing Snackbar
          Container(
            color: Colors.orange.shade50, // page color for Tab 3
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Button pressed in Tab 3!')),
                  );
                },
                child: Text('Click me'),
              ),
            ),
          ),

          // TAB 4 - ListView with Card widgets
          Container(
            color: Colors.purple.shade50, // page color for Tab 4
            child: ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: 8,
              itemBuilder: (context, index) {
                final itemNo = index + 1;
                return Card(
                  elevation: 3,
                  margin: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                  child: ListTile(
                    leading: CircleAvatar(child: Text('$itemNo')),
                    title: Text('Item $itemNo'),
                    subtitle: Text('Details for item $itemNo'),
                    trailing: Icon(Icons.more_vert),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Tapped item $itemNo')),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
