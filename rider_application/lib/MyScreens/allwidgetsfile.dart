import 'package:flutter/material.dart';

class WidgetsDemo extends StatefulWidget {
  const WidgetsDemo({super.key});

  @override
  State<WidgetsDemo> createState() => _WidgetsDemoState();
}

class _WidgetsDemoState extends State<WidgetsDemo> {
  bool _isChecked = false;
  int _radioValue = 0;
  int _selectedOptionIndex = -1;

  final List<String> fruits = [
    "Apple",
    "Banana",
    "Mango",
    "Cherry",
    "Pineapple",
    "Watermelon",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Widgets Examples")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ------------------ Labels ------------------
            const Text(
              "Labels",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text("Simple Text Label"),
            const Text(
              "Styled Label",
              style: TextStyle(color: Colors.blue, fontSize: 18),
            ),
            const Chip(label: Text("Chip Label")),
            const Divider(),

            /// ------------------ Input ------------------
            const Text(
              "Input Fields",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const TextField(decoration: InputDecoration(labelText: "Name")),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(
                helper: Text('Hello'),
                // helperText: 'hello',
                border: OutlineInputBorder(),
                hintText: "Enter Email",
                // label: Text('Name'),
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock),
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const Divider(),

            /// ------------------ Buttons ------------------
            const Text(
              "Buttons",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(
              style: ButtonStyle(),
              onPressed: () {},
              child: const Text("Elevated Button"),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text("Outlined Button"),
            ),
            TextButton(onPressed: () {}, child: const Text("Text Button")),
            IconButton(onPressed: () {}, icon: const Icon(Icons.fmd_good)),
            const Divider(),

            /// ------------------ Radio Buttons ------------------
            const Text(
              "Radio Buttons",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Radio(
                  value: 0,
                  groupValue: _radioValue,
                  onChanged: (val) => setState(() => _radioValue = val!),
                ),
                const Text("Option 1"),
                Radio(
                  value: 1,
                  groupValue: _radioValue,
                  onChanged: (val) => setState(() => _radioValue = val!),
                ),
                const Text("Option 2"),
              ],
            ),
            ListTile(
              title: const Text("Option 3"),
              leading: Radio(
                value: 2,
                groupValue: _radioValue,
                onChanged: (val) => setState(() => _radioValue = val!),
              ),
            ),
            const Divider(),

            /// ------------------ Checkboxes ------------------
            const Text(
              "Checkboxes",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Checkbox(
              value: _isChecked,
              onChanged: (val) => setState(() => _isChecked = val!),
            ),
            Switch(
              value: _isChecked,
              onChanged: (val) => setState(() => _isChecked = val),
            ),
            const Divider(),

            /// ------------------ CheckboxListTile ------------------
            const Text(
              "CheckboxListTile",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            CheckboxListTile(
              title: const Text("Accept Terms"),
              value: _isChecked,
              onChanged: (val) => setState(() => _isChecked = val!),
            ),
            const Divider(),

            /// ------------------ Lists ------------------
            const Text(
              "Lists",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const ListTile(
              leading: Icon(Icons.star),
              title: Text("ListTile Example"),
            ),
            ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: const Text("User"),
              subtitle: const Text("Subtitle"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
            const Divider(),

            /// ------------------ ListView ------------------
            const Text(
              "ListView",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text("Item 1"),
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text("Item 2"),
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text("Item 3"),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),

            /// ------------------ ListView.builder ------------------
            const Text(
              "ListView.builder",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 150,
              child: ListView.builder(
                itemCount: fruits.length,
                itemBuilder: (context, index) => ListTile(
                  leading: const Icon(
                    Icons.local_grocery_store,
                    color: Colors.green,
                  ),
                  title: Text(fruits[index]),
                ),
              ),
            ),
            const Divider(),

            /// ------------------ ListView.separated ------------------
            const Text(
              "ListView.separated",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 150,
              child: ListView.separated(
                itemCount: fruits.length,
                itemBuilder: (context, index) =>
                    ListTile(title: Text(fruits[index])),
                separatorBuilder: (context, index) => const Divider(),
              ),
            ),
            const Divider(),

            /// ------------------ GridView ------------------
            const Text(
              "GridView",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 200,
              child: GridView.count(
                crossAxisCount: 3,
                children: List.generate(6, (index) {
                  return Card(
                    color: Colors.blueAccent,
                    child: Center(
                      child: Text(
                        "Item $index",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const Divider(),

            /// ------------------ Searching / Autocomplete ------------------
            const Text(
              "Autocomplete (Search Suggestions)",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Autocomplete<String>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<String>.empty();
                }
                return fruits.where((String fruit) {
                  return fruit.toLowerCase().contains(
                    textEditingValue.text.toLowerCase(),
                  );
                });
              },
              onSelected: (String selection) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("You selected $selection")),
                );
              },
            ),
            const Divider(),

            /// ------------------ PageView ------------------
            const Text(
              "PageView (Horizontal Scroll)",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 200,
              child: PageView(
                children: [
                  Container(
                    color: Colors.red,
                    child: const Center(
                      child: Text(
                        "Page 1",
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.green,
                    child: const Center(
                      child: Text(
                        "Page 2",
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.blue,
                    child: const Center(
                      child: Text(
                        "Page 3",
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),

            /// ------------------ Custom Widgets ------------------
            const Text(
              "Custom Widget",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            CustomCard(title: "Custom Card 1", color: Colors.purple),
            CustomCard(title: "Custom Card 2", color: Colors.orange),
          ],
        ),
      ),
    );
  }
}

/// ------------------ Custom Widget Example ------------------
class CustomCard extends StatelessWidget {
  final String title;
  final Color color;
  const CustomCard({super.key, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}
