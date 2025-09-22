import 'package:flutter/material.dart';
import 'package:rider_application/MyScreens/adtask_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedindex = 0;

  /// Form Key
  final _formKey = GlobalKey<FormState>();

  /// Categories
  final List<Map<String, dynamic>> _categories = [
    {"icon": Icons.work, "label": "Work"},
    {"icon": Icons.privacy_tip, "label": "Privacy"},
    {"icon": Icons.shopping_cart, "label": "Cart"},
    {"icon": Icons.favorite, "label": "Heart"},
  ];

  final List<String> _options = [
    "Finished Report",
    "Project Planning",
    "Assignment",
    "Yoga",
  ];

  /// Track selected option index (-1 means none selected)
  int _selectedOptionIndex = -1;

  /// Fruits items
  final List<String> _items = [
    'Apple',
    'Banana',
    'Cherry',
    'Date',
    'Grapes',
    'Mango',
    'Orange',
    'Pineapple',
    'Watermelon',
  ];

  /// Text controller for search
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey, // ✅ wrap everything in a Form
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Search bar (as a TextFormField now)
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Autocomplete<String>(
                      optionsBuilder: (TextEditingValue texteditingvalue) {
                        if (texteditingvalue.text == '') {
                          return Iterable<String>.empty();
                        }
                        return _items.where(
                          (item) => item.toLowerCase().contains(
                            texteditingvalue.text.toLowerCase(),
                          ),
                        );
                      },
                      fieldViewBuilder:
                          (context, controller, FocusNode, onEditingComplete) {
                            return TextField(
                              controller: controller,
                              focusNode: FocusNode,
                              onEditingComplete: onEditingComplete,
                              decoration: InputDecoration(
                                hintText: "Search fruits...",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                prefix: IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.search),
                                ),
                              ),
                            );
                          },
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// Categories label
                  const Text(
                    'Categories',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  /// Categories Grid (Compact)
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(4),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.8,
                        ),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _categories[index]["icon"],
                              size: 28,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _categories[index]["label"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 12),

                  /// Fruits List (ListTiles)
                  const Text(
                    'Fruits',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _items.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const Icon(
                          Icons.local_grocery_store,
                          color: Colors.green,
                        ),
                        title: Text(
                          _items[index],
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Colors.grey,
                        ),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("You tapped on ${_items[index]}"),
                            ),
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 12),

                  /// Tasks section
                  const Text(
                    'Tasks',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  Column(
                    children: List.generate(_options.length, (index) {
                      return CheckboxListTile(
                        shape: const CircleBorder(),
                        value: _selectedOptionIndex == index,
                        title: Text(_options[index]),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (value) {
                          setState(() {
                            if (value == true) {
                              _selectedOptionIndex = index;
                            } else {
                              _selectedOptionIndex = -1;
                            }
                          });
                        },
                      );
                    }),
                  ),

                  const SizedBox(height: 20),

                  /// Submit button
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Form Submitted Successfully!"),
                            ),
                          );
                        }
                      },
                      child: const Text("Submit Form"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      /// Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedindex,
        onTap: (value) {
          setState(() {
            _selectedindex = value;
          });
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.blue),
            label: '',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today, color: Colors.blue),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return const AddTaskScreen();
                    },
                  ),
                );
              },
              icon: const Icon(
                Icons.add_circle,
                size: 45,
                color: Colors.deepPurpleAccent,
              ),
            ),
            label: '',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.file_copy, color: Colors.blue),
            label: '',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: Colors.blue),
            label: '',
          ),
        ],
      ),
    );
  }
}
