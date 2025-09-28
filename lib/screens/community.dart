import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../pages/task_page.dart';
import '../pages/training_page.dart';
import 'category_screen.dart';
import 'home_screen.dart';

class CommunityPage extends StatefulWidget {
  final int initialIndex;
  const CommunityPage({super.key, required this.initialIndex});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  int _selectedIndex = 0;
  final List _widgetOptions = [
    HomeScreen(initialIndex: 0,),
    CategoryScreen(initialIndex: 1),
    TaskPage(initialIndex: 2),
    TrainingScreen(initialIndex: 3),
    SizedBox(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, "/home",
            arguments: {"index": index}
        );
        break;
      case 1:
        Navigator.pushReplacementNamed(context, "/category",
            arguments: {"index": index}
        );
        break;
      case 2:
        Navigator.pushReplacementNamed(context, "/task",
            arguments: {"index": index}
        );
        break;
      case 3:
        Navigator.pushReplacementNamed(context, "/training",
            arguments: {"index": index}
        );
        break;
      case 4:
        Navigator.pushReplacementNamed(context, "/community",
            arguments: {"index": index}
        );
        break;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "🌍 Farming Community",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green.shade700,
        elevation: 6,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionCard(
            context,
            title: "💬 Discussions / Forums",
            subtitle: "Ask questions, share tips & get answers",
            color: Colors.blue.shade100,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DiscussionPage()),
              );
            },
          ),
          _buildSectionCard(
            context,
            title: "📖 Knowledge Sharing",
            subtitle: "Share best practices & success stories",
            color: Colors.orange.shade100,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const KnowledgePage()),
              );
            },
          ),
          _buildSectionCard(
            context,
            title: "👩‍🌾 Expert Q&A",
            subtitle: "Talk with verified agricultural experts",
            color: Colors.purple.shade100,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ExpertsPage()),
              );
            },
          ),
          _buildSectionCard(
            context,
            title: "🛒 Marketplace / Exchange",
            subtitle: "Buy & sell seeds, tools, fertilizers",
            color: Colors.green.shade100,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MarketplacePage()),
              );
            },
          ),
          _buildSectionCard(
            context,
            title: "📅 Events & Training",
            subtitle: "Workshops, webinars, govt schemes",
            color: Colors.teal.shade100,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EventsPage()),
              );
            },
          ),
          _buildSectionCard(
            context,
            title: "📊 Polls & Surveys",
            subtitle: "Participate in community polls",
            color: Colors.red.shade100,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PollsPage()),
              );
            },
          ),
          _buildSectionCard(
            context,
            title: "🏆 Leaderboard / Rewards",
            subtitle: "Top contributors of the week",
            color: Colors.yellow.shade100,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LeaderboardPage()),
              );
            },
          ),
          _buildSectionCard(
            context,
            title: "👥 Farmer Groups",
            subtitle: "Join groups based on your interests",
            color: Colors.indigo.shade100,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GroupsPage()),
              );
            },
          ),
          _buildSectionCard(
            context,
            title: "📚 Resource Library",
            subtitle: "Access tutorials, guides & PDFs",
            color: Colors.brown.shade100,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ResourcesPage()),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white, // navbar background
        selectedItemColor: Colors.green.shade700, // icon + label when active
        unselectedItemColor: Colors.grey.shade600, // icon + label when inactive
        showUnselectedLabels: false, // keep labels visible always
        showSelectedLabels: true,
        selectedIconTheme: IconThemeData(
          color: Colors.green,
        ),
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: Colors.green,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: "Tasks",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Training",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: "Community",
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required Color color,
        required VoidCallback onTap,
      }) {
    return Card(
      color: color,
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(18),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.black54, fontSize: 14),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.black54, size: 18),
        onTap: onTap,
      ),
    );
  }
}

// Placeholder pages for each section:

class DiscussionPage extends StatefulWidget {
  const DiscussionPage({super.key});

  @override
  State<DiscussionPage> createState() => _DiscussionPageState();
}

class _DiscussionPageState extends State<DiscussionPage> {
  final List<Map<String, dynamic>> _threads = [
    {
      "title": "🌱 Best fertilizer for rice crops?",
      "author": "Farmer Raju",
      "replies": 12,
      "likes": 34,
      "answered": true,
    },
    {
      "title": "🐄 How to prevent cow diseases in monsoon?",
      "author": "Farmer Anita",
      "replies": 8,
      "likes": 20,
      "answered": false,
    },
    {
      "title": "💧 Drip irrigation vs sprinkler – which is better?",
      "author": "Farmer Sunil",
      "replies": 15,
      "likes": 42,
      "answered": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text(
          "💬 Discussions",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green.shade700,
        actions: [
          IconButton(
            onPressed: () {
              _showNewThreadDialog(context);
            },
            icon: const Icon(Icons.add_comment, color: Colors.white),
            tooltip: "Start a New Discussion",
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _threads.length,
        itemBuilder: (context, index) {
          final thread = _threads[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                thread["title"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.green.shade200,
                      child: const Icon(Icons.person, size: 16, color: Colors.black),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      thread["author"],
                      style: const TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                    const Spacer(),
                    if (thread["answered"])
                      Container(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.shade600,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          "✅ Answered",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                  ],
                ),
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.reply, size: 16, color: Colors.blue),
                    const SizedBox(width: 3),
                    Text("${thread["replies"]}"),
                  ]),
                  const SizedBox(height: 6),
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.thumb_up, size: 16, color: Colors.redAccent),
                    const SizedBox(width: 3),
                    Text("${thread["likes"]}"),
                  ]),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DiscussionDetailPage(thread: thread),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  void _showNewThreadDialog(BuildContext context) {
    final TextEditingController titleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Start a New Discussion"),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(
            hintText: "Enter your discussion topic",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                setState(() {
                  _threads.add({
                    "title": titleController.text,
                    "author": "You",
                    "replies": 0,
                    "likes": 0,
                    "answered": false,
                  });
                });
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade700,
            ),
            child: const Text("Post"),
          ),
        ],
      ),
    );
  }
}

// Thread detail page
class DiscussionDetailPage extends StatelessWidget {
  final Map<String, dynamic> thread;

  const DiscussionDetailPage({super.key, required this.thread});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(thread["title"]),
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.green.shade200,
                  child: const Icon(Icons.person, color: Colors.black),
                ),
                const SizedBox(width: 10),
                Text(
                  "Posted by ${thread["author"]}",
                  style: const TextStyle(fontSize: 16, color: Colors.black54),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              "This is a placeholder detail page for the topic:\n\n${thread["title"]}\n\nHere, farmers can add replies, share tips, and interact with each other.",
              style: const TextStyle(fontSize: 16),
            ),
            const Spacer(),
            TextField(
              decoration: InputDecoration(
                hintText: "Write a reply...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.send),
              label: const Text("Post Reply"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                minimumSize: const Size(double.infinity, 50),
              ),
            )
          ],
        ),
      ),
    );
  }
}



class KnowledgePage extends StatefulWidget {
  const KnowledgePage({super.key});

  @override
  State<KnowledgePage> createState() => _KnowledgePageState();
}

class _KnowledgePageState extends State<KnowledgePage> {
  final List<Map<String, dynamic>> _stories = [
    {
      "title": "🌾 High yield with organic manure",
      "author": "Farmer Meera",
      "content":
      "I switched to organic manure last season and saw a 30% increase in wheat yield!",
      "likes": 56,
      "featured": true,
    },
    {
      "title": "💧 Drip irrigation success",
      "author": "Farmer Kiran",
      "content":
      "Using drip irrigation saved me 40% water and my sugarcane grew healthier.",
      "likes": 42,
      "featured": false,
    },
    {
      "title": "🌱 Mixed cropping benefits",
      "author": "Farmer Arun",
      "content":
      "Tried growing pulses along with rice, soil fertility improved and pests reduced.",
      "likes": 28,
      "featured": false,
    },
  ];

  void _showNewStoryDialog(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          "✍ Share Your Knowledge",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: contentController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Your Experience",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.send, color: Colors.white),
            onPressed: () {
              if (titleController.text.isNotEmpty &&
                  contentController.text.isNotEmpty) {
                setState(() {
                  _stories.add({
                    "title": titleController.text,
                    "author": "You",
                    "content": contentController.text,
                    "likes": 0,
                    "featured": false,
                  });
                });
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10))),
            label: const Text("Post"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200, // light background for clarity
      appBar: AppBar(
        title: const Text(
          "📖 Knowledge Sharing",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepOrange,
        actions: [
          IconButton(
            onPressed: () => _showNewStoryDialog(context),
            icon: const Icon(Icons.add_circle_outline, color: Colors.white),
            tooltip: "Share New Story",
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: _stories.length,
        itemBuilder: (context, index) {
          final story = _stories[index];
          return Card(
            color: Colors.white, // white card for maximum text visibility
            margin: const EdgeInsets.symmetric(vertical: 10),
            elevation: 6,
            shadowColor: Colors.black26,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Author row
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.deepOrange,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        story["author"],
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black),
                      ),
                      const Spacer(),
                      if (story["featured"])
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.deepOrange,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "🌟 Featured",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Title
                  Text(
                    story["title"],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black),
                  ),

                  const SizedBox(height: 8),

                  // Content
                  Text(
                    story["content"],
                    style: const TextStyle(
                        fontSize: 15, color: Colors.black87, height: 1.4),
                  ),

                  const SizedBox(height: 12),

                  // Likes row
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            story["likes"]++;
                          });
                        },
                        icon: const Icon(Icons.favorite, color: Colors.red),
                      ),
                      Text(
                        "${story["likes"]} likes",
                        style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}





class ExpertsPage extends StatefulWidget {
  const ExpertsPage({super.key});

  @override
  State<ExpertsPage> createState() => _ExpertsPageState();
}

class _ExpertsPageState extends State<ExpertsPage> {
  final List<Map<String, dynamic>> _questions = [
    {
      "question": "🌱 How can I improve soil fertility naturally?",
      "author": "Farmer Ramesh",
      "answers": [
        {
          "expert": "Dr. Mehta (Soil Scientist)",
          "answer":
          "You can try green manuring, crop rotation with legumes, and adding compost. These methods naturally improve soil health.",
          "likes": 12,
        }
      ],
    },
    {
      "question": "💧 What’s the best irrigation for sugarcane?",
      "author": "Farmer Anita",
      "answers": [
        {
          "expert": "Prof. Iyer (Agri Expert)",
          "answer":
          "Drip irrigation is the most efficient. It reduces water wastage by 40% and improves yield significantly.",
          "likes": 9,
        }
      ],
    },
  ];

  void _askNewQuestion(BuildContext context) {
    final questionController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("❓ Ask an Expert"),
        content: TextField(
          controller: questionController,
          decoration: const InputDecoration(
              hintText: "Type your question here...",
              border: OutlineInputBorder()),
          maxLines: 3,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () {
              if (questionController.text.isNotEmpty) {
                setState(() {
                  _questions.add({
                    "question": questionController.text,
                    "author": "You",
                    "answers": []
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Post"),
          )
        ],
      ),
    );
  }

  void _addExpertAnswer(BuildContext context, int index) {
    final answerController = TextEditingController();
    final expertNameController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("✍️ Add Expert Answer"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: expertNameController,
              decoration: const InputDecoration(
                  hintText: "Expert name (e.g., Dr. Patel)",
                  border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: answerController,
              maxLines: 3,
              decoration: const InputDecoration(
                  hintText: "Expert’s answer...",
                  border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {
              if (expertNameController.text.isNotEmpty &&
                  answerController.text.isNotEmpty) {
                setState(() {
                  _questions[index]["answers"].add({
                    "expert": expertNameController.text,
                    "answer": answerController.text,
                    "likes": 0,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Submit"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text("👨‍🌾 Q&A with Experts",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () => _askNewQuestion(context),
            icon: const Icon(Icons.add_circle_outline, color: Colors.white),
            tooltip: "Ask Question",
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: _questions.length,
        itemBuilder: (context, index) {
          final q = _questions[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Question
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.green.shade200,
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              q["question"],
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.black87),
                            ),
                            const SizedBox(height: 4),
                            Text("— ${q["author"]}",
                                style: TextStyle(
                                    color: Colors.grey.shade600, fontSize: 13)),
                          ],
                        ),
                      )
                    ],
                  ),
                  const Divider(height: 20, thickness: 1),

                  // Answers
                  if (q["answers"].isEmpty)
                    const Text("⏳ No expert answers yet.",
                        style: TextStyle(color: Colors.black54))
                  else
                    ...q["answers"].map<Widget>((a) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.teal.shade50,
                          border: Border.all(color: Colors.teal.shade200),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.verified,
                                    color: Colors.teal, size: 20),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(a["expert"],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.teal,
                                          fontSize: 14)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(a["answer"],
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black87)),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                IconButton(
                                    onPressed: () {
                                      setState(() {
                                        a["likes"]++;
                                      });
                                    },
                                    icon: const Icon(
                                        Icons.thumb_up_alt_outlined,
                                        size: 20,
                                        color: Colors.teal)),
                                Text("${a["likes"]} likes",
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.black87)),
                              ],
                            )
                          ],
                        ),
                      );
                    }).toList(),

                  const SizedBox(height: 6),

                  // Add Expert Answer button
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => _addExpertAnswer(context, index),
                      icon: const Icon(Icons.edit,
                          size: 18, color: Colors.green),
                      label: const Text("Add Expert Answer",
                          style: TextStyle(color: Colors.green)),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}



class MarketplacePage extends StatefulWidget {
  const MarketplacePage({super.key});

  @override
  State<MarketplacePage> createState() => _MarketplacePageState();
}

class _MarketplacePageState extends State<MarketplacePage> {
  final List<Map<String, dynamic>> _products = [
    {
      "title": "🌾 Organic Wheat Seeds",
      "price": "₹1200 / 50kg",
      "seller": "Farmer Rajesh",
      "location": "Punjab",
      "image": "https://img.freepik.com/free-photo/wheat-grains_1150-11087.jpg",
      "category": "Seeds"
    },
    {
      "title": "💧 Drip Irrigation Kit",
      "price": "₹3500",
      "seller": "AgriTools Pvt Ltd",
      "location": "Maharashtra",
      "image": "https://img.freepik.com/free-photo/drip-irrigation-system_181624-37050.jpg",
      "category": "Irrigation"
    },
    {
      "title": "🐄 Desi Cow",
      "price": "₹40,000",
      "seller": "Farmer Anita",
      "location": "Haryana",
      "image": "https://img.freepik.com/free-photo/indian-cow_181624-23521.jpg",
      "category": "Livestock"
    },
    {
      "title": "🚜 Mini Tractor",
      "price": "₹2,50,000",
      "seller": "Green Motors",
      "location": "UP",
      "image": "https://img.freepik.com/free-photo/tractor-field_181624-32090.jpg",
      "category": "Machinery"
    },
  ];

  String _selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    final categories = ["All", "Seeds", "Fertilizers", "Irrigation", "Livestock", "Machinery"];

    final filteredProducts = _selectedCategory == "All"
        ? _products
        : _products.where((p) => p["category"] == _selectedCategory).toList();

    final screenWidth = MediaQuery.of(context).size.width;

    // 🛠️ Responsive Grid Count
    int crossAxisCount = 2;
    if (screenWidth > 900) {
      crossAxisCount = 4;
    } else if (screenWidth > 600) {
      crossAxisCount = 3;
    }

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text("🛒 Marketplace",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Colors.white),
            tooltip: "Post a Product",
            onPressed: () => _showAddProductDialog(context),
          )
        ],
      ),
      body: Column(
        children: [
          // 🔽 Category Filter
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Colors.green.shade100,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      selectedColor: Colors.green,
                      labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black),
                      onSelected: (_) {
                        setState(() => _selectedCategory = cat);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // 🛍️ Product Listings
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount, // responsive count
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7, // ensures no RenderFlex overflow
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final p = filteredProducts[index];
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product Image
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        child: AspectRatio(
                          aspectRatio: 16 / 9, // keep image ratio fixed
                          child: Image.network(
                            p["image"],
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // Product Details
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              return SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                child: ConstrainedBox(
                                  constraints:
                                  BoxConstraints(minHeight: constraints.maxHeight),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(p["title"],
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14)),
                                      const SizedBox(height: 4),
                                      Text(p["price"],
                                          style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(Icons.person,
                                              size: 14, color: Colors.grey),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(p["seller"],
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey),
                                                overflow: TextOverflow.ellipsis),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          const Icon(Icons.location_on,
                                              size: 14, color: Colors.red),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(p["location"],
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey),
                                                overflow: TextOverflow.ellipsis),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton.icon(
                                          style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.green,
                                              minimumSize: const Size.fromHeight(36)),
                                          onPressed: () {
                                            _showContactDialog(context, p);
                                          },
                                          icon: const Icon(Icons.phone, size: 16),
                                          label: const Text("Contact Seller"),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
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
  }

  // 📌 Post Product Dialog
  void _showAddProductDialog(BuildContext context) {
    final titleController = TextEditingController();
    final priceController = TextEditingController();
    final sellerController = TextEditingController();
    final locationController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Post New Product"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: "Product Title")),
              TextField(controller: priceController, decoration: const InputDecoration(labelText: "Price")),
              TextField(controller: sellerController, decoration: const InputDecoration(labelText: "Seller Name")),
              TextField(controller: locationController, decoration: const InputDecoration(labelText: "Location")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty &&
                  priceController.text.isNotEmpty) {
                setState(() {
                  _products.add({
                    "title": titleController.text,
                    "price": priceController.text,
                    "seller": sellerController.text,
                    "location": locationController.text,
                    "image": "https://via.placeholder.com/150",
                    "category": "Other"
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Post"),
          )
        ],
      ),
    );
  }

  // 📞 Contact Seller
  void _showContactDialog(BuildContext context, Map<String, dynamic> product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Contact ${product["seller"]}"),
        content: Text("This is a safe contact system.\n\n"
            "For privacy, you may chat inside the app (future feature).\n\n"
            "📍 Location: ${product["location"]}\n💰 Price: ${product["price"]}"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
          ElevatedButton(
              onPressed: () {}, child: const Text("Message Seller"))
        ],
      ),
    );
  }
}


class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  final List<Map<String, String>> _events = [
    {
      "title": "🌾 Organic Farming Workshop",
      "date": "5 Sep 2025",
      "location": "Delhi Agricultural University",
      "description": "Learn sustainable farming methods and organic crop care.",
      "image":
      "assets/images/Cultivating Organic Greens.png"
    },
    {
      "title": "🚜 Modern Farming Expo",
      "date": "12 Sep 2025",
      "location": "Hyderabad Expo Center",
      "description": "Showcasing latest farming equipment and agri-tech.",
      "image":
      "assets/images/modern_farming_expo.png"
    },
    {
      "title": "💧 Irrigation & Water Management Training",
      "date": "20 Sep 2025",
      "location": "Bangalore Agri Center",
      "description": "Hands-on training for drip and sprinkler irrigation systems.",
      "image":
      "assets/images/irrigation.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery
        .of(context)
        .size
        .width;

    // responsive layout
    int crossAxisCount = 1;
    if (screenWidth > 900) {
      crossAxisCount = 3;
    } else if (screenWidth > 600) {
      crossAxisCount = 2;
    }

    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text("📅 Events & Training"),
        backgroundColor: Colors.teal,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.8,
        ),
        itemCount: _events.length,
        itemBuilder: (context, index) {
          final event = _events[index];
          return GestureDetector(
            onTap: () => _showDetailsDialog(context, event),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.antiAlias,
              elevation: 5,
              child: Stack(
                children: [
                  // background image
                  Positioned.fill(
                    child: Image.asset(
                      event["image"]!,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // gradient overlay
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.6),
                            Colors.transparent
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                  ),
                  // text content
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(event["title"]!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  blurRadius: 6,
                                  color: Colors.black54,
                                  offset: Offset(1, 1),
                                )
                              ],
                            )),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today,
                                size: 14, color: Colors.white70),
                            const SizedBox(width: 4),
                            Text(event["date"]!,
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 13)),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.location_on,
                                size: 14, color: Colors.redAccent),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                event["location"]!,
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 13),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showDetailsDialog(BuildContext context, Map<String, String> event) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(event["title"]!),
          content: SingleChildScrollView( // ✅ prevents RenderFlex issues
            child: Column(
              mainAxisSize: MainAxisSize.min, // ✅ only take needed height
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(event["image"]!, fit: BoxFit.cover),
                const SizedBox(height: 10),
                Text(
                  event["description"]!,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Your Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: "Phone Number",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "✅ Registered for ${event["title"]}. We will contact you.",
                    ),
                    backgroundColor: Colors.teal,
                  ),
                );
              },
              child: const Text("Register"),
            ),
          ],
        );
      },
    );
  }
}


class PollsPage extends StatefulWidget {
  const PollsPage({super.key});

  @override
  State<PollsPage> createState() => _PollsPageState();
}

class _PollsPageState extends State<PollsPage> {
  String? _selectedOption;
  bool _voted = false;

  final Map<String, int> _pollResults = {
    "Organic Fertilizer": 40,
    "Chemical Fertilizer": 25,
    "Mixed (Both)": 35,
  };

  final List<Map<String, dynamic>> _surveyQuestions = [
    {
      "question": "💧 How often do you irrigate your crops?",
      "options": ["Daily", "Weekly", "As needed"]
    },
    {
      "question": "🌱 What is your preferred crop?",
      "options": ["Rice", "Wheat", "Vegetables", "Fruits"]
    },
    {
      "question": "🚜 Do you use modern machinery?",
      "options": ["Yes", "No", "Sometimes"]
    },
  ];

  Map<int, String> _surveyAnswers = {};
  final TextEditingController _feedbackController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("📊 Polls & Surveys"),
        backgroundColor: Colors.teal,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poll of the Day
            _buildCard(
              title: "🌟 Poll of the Day",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Which type of fertilizer do you prefer?",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  if (!_voted)
                    Column(
                      children: _pollResults.keys.map((option) {
                        return RadioListTile<String>(
                          title: Text(option,
                              style: const TextStyle(color: Colors.black)),
                          value: option,
                          groupValue: _selectedOption,
                          onChanged: (value) {
                            setState(() {
                              _selectedOption = value;
                            });
                          },
                        );
                      }).toList(),
                    ),
                  if (!_voted)
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal),
                        onPressed: () {
                          if (_selectedOption != null) {
                            setState(() {
                              _pollResults[_selectedOption!] =
                                  _pollResults[_selectedOption!]! + 1;
                              _voted = true;
                            });
                          }
                        },
                        child: const Text("Vote"),
                      ),
                    ),
                  if (_voted) ...[
                    const SizedBox(height: 10),
                    const Text("📈 Poll Results:",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.black)),
                    const SizedBox(height: 10),
                    ..._pollResults.entries.map((entry) {
                      int total = _pollResults.values.reduce((a, b) => a + b);
                      double percent = (entry.value / total) * 100;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${entry.key} (${percent.toStringAsFixed(1)}%)",
                            style: const TextStyle(color: Colors.black87),
                          ),
                          LinearProgressIndicator(
                            value: percent / 100,
                            color: Colors.teal,
                            backgroundColor: Colors.teal.shade100,
                          ),
                          const SizedBox(height: 10),
                        ],
                      );
                    })
                  ],
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Survey Section
            _buildCard(
              title: "📝 Farmer Survey",
              child: Column(
                children: [
                  ..._surveyQuestions.asMap().entries.map((entry) {
                    int index = entry.key;
                    var question = entry.value;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(question["question"],
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black)),
                        ...question["options"].map<Widget>((option) {
                          return RadioListTile<String>(
                            title: Text(option,
                                style: const TextStyle(color: Colors.black)),
                            value: option,
                            groupValue: _surveyAnswers[index],
                            onChanged: (value) {
                              setState(() {
                                _surveyAnswers[index] = value!;
                              });
                            },
                          );
                        }).toList(),
                        const Divider(),
                      ],
                    );
                  }),
                  Center(
                    child: ElevatedButton(
                      style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                            Text("✅ Thank you for completing the survey!"),
                            backgroundColor: Colors.teal,
                          ),
                        );
                      },
                      child: const Text("Submit Survey"),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Trending Topics
            _buildCard(
              title: "🔥 Trending Farmer Discussions",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  ListTile(
                    leading: Icon(Icons.water_drop, color: Colors.teal),
                    title: Text("Best irrigation techniques for dry season",
                        style: TextStyle(color: Colors.black)),
                  ),
                  ListTile(
                    leading: Icon(Icons.eco, color: Colors.teal),
                    title: Text("Organic farming benefits for soil health",
                        style: TextStyle(color: Colors.black)),
                  ),
                  ListTile(
                    leading: Icon(Icons.agriculture, color: Colors.teal),
                    title: Text("How to increase crop yield sustainably",
                        style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Feedback Section
            _buildCard(
              title: "💡 Suggestions & Feedback",
              child: Column(
                children: [
                  TextField(
                    controller: _feedbackController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: "Write your feedback here...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    style:
                    ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                    onPressed: () {
                      if (_feedbackController.text.isNotEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                "✅ Feedback received: ${_feedbackController.text}"),
                            backgroundColor: Colors.teal,
                          ),
                        );
                        _feedbackController.clear();
                      }
                    },
                    child: const Text("Submit Feedback"),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Fun Fact
            _buildCard(
              title: "🌍 Fun Fact of the Day",
              child: const Text(
                "Did you know? 🌱 Organic farming not only improves soil fertility but also reduces water usage by up to 30% compared to conventional farming!",
                style: TextStyle(fontSize: 15, color: Colors.black87),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({required String title, required Widget child}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal)),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}



class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  final List<String> panchayats = ["Bhagalpur", "Sabour", "Nathnagar", "Sultanganj", "Kahalgaon"];
  String activePanchayat = "All";
  final TextEditingController searchController = TextEditingController();

  late ConfettiController confettiController;

  List<Map<String, dynamic>> farmers = [
    {"name": "Asha Devi", "panchayat": "Bhagalpur", "crop": "Wheat", "points": 1280, "streak": 12, "badges": ["Soil Saver","Water Wise"], "shareNote":"harvest moisture at 22%"},
    {"name": "Rakesh Kumar", "panchayat": "Sabour", "crop": "Maize", "points": 1190, "streak": 9, "badges": ["Mixed-crop Pro"], "shareNote":"reduced urea by 20%"},
    {"name": "Fatima Khatoon", "panchayat": "Nathnagar", "crop": "Paddy", "points": 1125, "streak": 15, "badges": ["SRI Champion","Soil Saver"], "shareNote":"saved 15% water"},
    {"name": "Sunil Mandal", "panchayat": "Kahalgaon", "crop": "Lentil", "points": 990, "streak": 6, "badges": ["Organic Advocate"], "shareNote":"neem oil success"},
    {"name": "Priya Singh", "panchayat": "Sultanganj", "crop": "Mustard", "points": 970, "streak": 10, "badges": ["Water Wise","Green Hero"], "shareNote":"cover crop magic"},
  ];

  List<Map<String,String>> feed = [
    {"user":"Asha Devi","text":"Completed 2-acre mulching. Soil moisture up!","emoji":"🌿"},
    {"user":"Rakesh Kumar","text":"Switched to drip on 1 hectare. Water saved.","emoji":"💧"},
    {"user":"Priya Singh","text":"Added green manure before sowing.","emoji":"🍀"},
  ];

  final List<String> allBadges = ["Soil Saver","Water Wise","Mixed-crop Pro","SRI Champion","Green Hero","IPM Defender","Carbon Cutter","Organic Advocate","Drone Scout"];

  bool joinedChallenge = false;

  @override
  void initState() {
    super.initState();
    confettiController = ConfettiController(duration: const Duration(seconds: 1));
  }

  @override
  void dispose() {
    confettiController.dispose();
    searchController.dispose();
    super.dispose();
  }

  void triggerConfetti() => confettiController.play();

  List<Map<String, dynamic>> get filteredFarmers {
    return farmers
        .where((f) => activePanchayat == "All" || f['panchayat'] == activePanchayat)
        .where((f) {
      final query = searchController.text.toLowerCase();
      return query.isEmpty ||
          f['name'].toLowerCase().contains(query) ||
          f['crop'].toLowerCase().contains(query) ||
          f['panchayat'].toLowerCase().contains(query);
    }).toList()
      ..sort((a, b) => b['points'].compareTo(a['points']));
  }

  int getChallengeProgress() => min(100, joinedChallenge ? 120 : 96 * 100 ~/ 200);

  List<Map<String, Object>> getTeamScores() {
    Map<String,int> scores = {};
    for(var f in farmers){
      scores[f['panchayat']] = (scores[f['panchayat']] ?? 0) + f['points'] as int;
    }
    return scores.entries
        .map((e) => {"panchayat": e.key, "points": e.value})
        .toList()
      ..sort((a, b) => (b['points'] as int) - (a['points'] as int));
  }

  Future<void> exportPDF() async {
    final pdf = pw.Document();
    final activeUser = farmers[0];
    pdf.addPage(
        pw.Page(
            build: (context) {
              return pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text("🌱 NAVDHARA LEADERBOARD", style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(height: 10),
                  pw.Text("Panchayat: $activePanchayat"),
                  pw.Text("Your Rank: ${filteredFarmers.indexOf(activeUser)+1} / ${filteredFarmers.length}"),
                  pw.Text("Points: ${activeUser['points']}"),
                  pw.Text("Streak: ${activeUser['streak']} days"),
                  pw.Text("Badges: ${(activeUser['badges'] as List).join(", ")}"),
                  pw.SizedBox(height: 10),
                  pw.Text("Top Performers", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                  pw.ListView.builder(
                      itemCount: filteredFarmers.length,
                      itemBuilder: (context,i){
                        final f = filteredFarmers[i];
                        return pw.Text("${i+1}. ${f['name']} - ${f['points']}");
                      })
                ],
              );
            }
        )
    );
    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1210),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1210),
        title: const Text(
          "Peer Sharing & Leaderboards",
          style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(onPressed: triggerConfetti, icon: const Icon(Icons.celebration, color: Colors.greenAccent)),
          IconButton(onPressed: exportPDF, icon: const Icon(Icons.picture_as_pdf, color: Colors.greenAccent)),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search
                  TextField(
                    controller: searchController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                        hintText: "Search farmer, crop, or village…",
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        filled: true,
                        fillColor: const Color(0xFF0E1A16),
                        prefixIcon: const Icon(Icons.search, color: Colors.greenAccent),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  // Panchayat Chips
                  SizedBox(
                    height: 36,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildChip("All"),
                        ...panchayats.map(_buildChip)
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Weekly Challenge
                  Card(
                    color: const Color(0xFF0F1815),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Weekly Community Challenge", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(
                            value: getChallengeProgress()/100,
                            backgroundColor: Colors.grey.shade800,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.greenAccent),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("${getChallengeProgress()}% complete", style: const TextStyle(color: Colors.greenAccent)),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.greenAccent, foregroundColor: Colors.black),
                                onPressed: (){
                                  setState(()=>joinedChallenge = !joinedChallenge);
                                  triggerConfetti();
                                },
                                child: Text(joinedChallenge ? "Leave Challenge" : "Join Challenge"),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Leaderboard
                  const Text("Leaderboard", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredFarmers.length,
                    itemBuilder: (context, index) {
                      final f = filteredFarmers[index];
                      final crown = index == 0 ? "👑" : index == 1 ? "🥈" : index == 2 ? "🥉" : "";
                      return Card(
                        color: const Color(0xFF0F1815),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFF42FFB5),
                            child: Text(f['name'].toString().split(" ").map((e) => e[0]).take(2).join(), style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                          ),
                          title: Text("${f['name']} $crown", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                          subtitle: Text("${f['panchayat']} • ${f['crop']} • Streak: ${f['streak']}d", style: const TextStyle(color: Colors.greenAccent)),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(onPressed: triggerConfetti, icon: const Icon(Icons.thumb_up, color: Colors.white)),
                              IconButton(onPressed: triggerConfetti, icon: const Icon(Icons.emoji_events, color: Colors.white)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  // Badges Showcase
                  const Text("Badges", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                  Wrap(
                    spacing: 8,
                    children: allBadges.map((b){
                      bool earned = farmers[0]['badges'].contains(b);
                      return Chip(
                        backgroundColor: earned ? Colors.greenAccent : Colors.grey.shade700,
                        label: Text(b, style: TextStyle(color: earned ? Colors.black : Colors.white, fontWeight: FontWeight.bold)),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  // Community Feed
                  const Text("Community Feed", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                  Column(
                    children: feed.map((f)=>Card(
                      color: const Color(0xFF0F1815),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(child: Text(f['user']![0])),
                        title: Text(f['user']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        subtitle: Text("${f['emoji']} ${f['text']}", style: const TextStyle(color: Colors.greenAccent)),
                        trailing: IconButton(
                          icon: const Icon(Icons.favorite_border, color: Colors.white),
                          onPressed: ()=>triggerConfetti(),
                        ),
                      ),
                    )).toList(),
                  ),
                  const SizedBox(height: 12),
                  // Village Teams
                  const Text("Village Teams", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                  Column(
                    children: getTeamScores().map((t) => Card(
                      color: const Color(0xFF0F1815),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      child: ListTile(
                        title: Text(
                          t['panchayat'] as String,
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        trailing: Text("${t['points']} pts", style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
                      ),
                    )).toList(),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [Colors.green, Colors.yellow, Colors.blue, Colors.purple, Colors.orange],
              createParticlePath: drawStar,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label){
    bool selected = activePanchayat == label;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        selected: selected,
        label: Text(label, style: TextStyle(color: selected ? Colors.black : Colors.white)),
        onSelected: (_) => setState(()=>activePanchayat = label),
        selectedColor: Colors.greenAccent,
        backgroundColor: Colors.grey.shade800,
      ),
    );
  }
}

// Optional: Confetti star path
Path drawStar(Size size){
  // Simple star path
  const int points = 5;
  double radius = size.width/2;
  final path = Path();
  for(int i=0;i<points;i++){
    double angle = (i*2*pi)/points - pi/2;
    double x = radius + radius*cos(angle);
    double y = radius + radius*sin(angle);
    if(i==0) path.moveTo(x,y);
    else path.lineTo(x,y);
  }
  path.close();
  return path;
}

// Star for confetti
// Path drawStar(Size size){
//   double degToRad(double deg) => deg * (pi/180.0);
//   const numberOfPoints = 5;
//   final halfWidth = size.width / 2;
//   final externalRadius = halfWidth;
//   final internalRadius = halfWidth / 2.5;
//   final path = Path();
//   final step = degToRad(360 / numberOfPoints);
//   final halfStep = step /2;
//   path.moveTo(size.width, halfWidth);
//   for(int i=1;i<=numberOfPoints;i++){
//     path.lineTo(halfWidth + externalRadius * cos(step*i - halfStep), halfWidth + externalRadius * sin(step*i - halfStep));
//     path.lineTo(halfWidth + internalRadius * cos(step*i), halfWidth + internalRadius * sin(step*i));
//   }
//   path.close();
//   return path;
// }



class GroupsPage extends StatefulWidget {
  const GroupsPage({super.key});

  @override
  State<GroupsPage> createState() => _GroupsPageState();
}

class _GroupsPageState extends State<GroupsPage> {
  String searchQuery = "";

  final groups = [
    {
      "name": "🌾 Organic Farmers Club",
      "members": "120",
      "desc": "Sharing techniques for organic farming & natural fertilizers.",
      "category": "Organic"
    },
    {
      "name": "🚜 Modern Farming Tech",
      "members": "85",
      "desc": "Using drones, IoT & smart irrigation for better yields.",
      "category": "Technology"
    },
    {
      "name": "💧 Water Conservation Group",
      "members": "60",
      "desc": "Ideas for sustainable irrigation and water-saving practices.",
      "category": "Water"
    },
    {
      "name": "🌱 Young Farmers Network",
      "members": "40",
      "desc": "A place for new-generation farmers to learn & collaborate.",
      "category": "Youth"
    },
  ];

  // ✅ Sanitize strings to prevent bad UTF-16 crashes
  String sanitize(String input) {
    return String.fromCharCodes(
      input.runes.where((int rune) {
        return rune >= 0x0000 && rune <= 0x10FFFF;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Filter groups based on search query
    final filteredGroups = groups
        .where((g) =>
    sanitize(g["name"]!).toLowerCase().contains(searchQuery.toLowerCase()) ||
        sanitize(g["desc"]!).toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(
        title: const Text("👥 Farmer Groups"),
        backgroundColor: Colors.indigo,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, size: 28),
            tooltip: "Create Group",
            onPressed: () {
              _showCreateGroupDialog();
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search groups...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 20),

            // 🌟 Featured Group
            const Text("🌟 Featured Group",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.blue)),
            const SizedBox(height: 10),
            Card(
              color: Colors.orange.shade100,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: Text("🌾", style: TextStyle(fontSize: 20)),
                ),
                title: Text(sanitize("Organic Farmers Club"),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(
                    sanitize("120 members • Best tips for organic farming"),
                    style: const TextStyle(color: Colors.black87)),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange.shade600),
                  onPressed: () {},
                  child: const Text("Join"),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // 📊 Categories
            const Text("📊 Categories",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.blue),),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: [
                _categoryChip("Organic", Colors.green),
                _categoryChip("Technology", Colors.blue),
                _categoryChip("Water", Colors.teal),
                _categoryChip("Youth", Colors.purple),
              ],
            ),
            const SizedBox(height: 25),

            // 📋 All Groups
            const Text("📋 All Groups",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.blue)),
            const SizedBox(height: 10),

            if (filteredGroups.isEmpty)
              const Center(
                  child: Text("❌ No groups found",
                      style: TextStyle(color: Colors.black54)))
            else
              ...filteredGroups.map((group) {
                final name = sanitize(group["name"]!);
                final members = sanitize(group["members"]!);
                final desc = sanitize(group["desc"]!);

                return Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo.shade100,
                      child: Text(name.characters.first,
                          style: const TextStyle(color: Colors.black)),
                    ),
                    title: Text(name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 16)),
                    subtitle: Text("$members members • $desc",
                        style: const TextStyle(color: Colors.black87)),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        size: 18, color: Colors.indigo),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _categoryChip(String label, Color color) {
    return Chip(
      label: Text(label,
          style: const TextStyle(color: Colors.white, fontSize: 14)),
      backgroundColor: color,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }

  // ✅ Dialog to create new group
  void _showCreateGroupDialog() {
    final nameController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text("➕ Create New Group"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Group Name"),
              ),
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
            ],
          ),
          actions: [
            TextButton(
              child: const Text("Cancel"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: const Text("Create"),
              onPressed: () {
                if (nameController.text.isNotEmpty &&
                    descController.text.isNotEmpty) {
                  setState(() {
                    groups.add({
                      "name": sanitize(nameController.text),
                      "members": "1",
                      "desc": sanitize(descController.text),
                      "category": "Custom"
                    });
                  });
                  Navigator.pop(context);
                }
              },
            ),
          ],
        );
      },
    );
  }
}


// 📚 Resource Page

class ResourcesPage extends StatelessWidget {
  const ResourcesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      {
        "title": "🎥 Videos",
        "desc": "Training and demo videos",
        "icon": Icons.play_circle_fill,
        "color": Colors.redAccent,
        "page": "/videos"
      },
      {
        "title": "🌟 Quick Tips",
        "desc": "Farming hacks & tips",
        "icon": Icons.lightbulb,
        "color": Colors.orange,
        "page": "/tips"
      },
      {
        "title": "📖 Research Magazines",
        "desc": "Agri journals & insights",
        "icon": Icons.library_books,
        "color": Colors.blueAccent,
        "page": "/magazines"
      },
      {
        "title": "🏛️ Govt Schemes",
        "desc": "Schemes & subsidies",
        "icon": Icons.account_balance,
        "color": Colors.green,
        "page": "/schemes"
      },
      {
        "title": "🌾 Modern Techniques",
        "desc": "Smart farming practices",
        "icon": Icons.agriculture,
        "color": Colors.teal,
        "page": "/techniques"
      },
      {
        "title": "💧 Irrigation Methods",
        "desc": "Efficient water saving",
        "icon": Icons.water_drop,
        "color": Colors.lightBlue,
        "page": "/irrigation"
      },
      {
        "title": "🐛 Pest Management",
        "desc": "Eco-friendly solutions",
        "icon": Icons.bug_report,
        "color": Colors.brown,
        "page": "/pest"
      },
      {
        "title": "📊 Market Prices",
        "desc": "Check mandi rates",
        "icon": Icons.trending_up,
        "color": Colors.purple,
        "page": "/market"
      },
    ];

    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        title: const Text("📚 Resource Library"),
        backgroundColor: Colors.brown,
        elevation: 3,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true, // 🔥 fixes RenderFlex issue
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.1,
          children: sections.map((section) {
            return GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, section["page"] as String);
              },
              child: Card(
                color: (section["color"] as Color).withOpacity(0.15),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(section["icon"] as IconData,
                          size: 40, color: section["color"] as Color),
                      const SizedBox(height: 12),
                      Text(
                        section["title"] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        section["desc"] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}












// Reusable basic page template

// Widget _basicPage(BuildContext context, String title, Color bgColor) {
//   return Scaffold(
//     backgroundColor: bgColor,
//     appBar: AppBar(
//       title: Text(
//         title,
//         style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//       ),
//       backgroundColor: Colors.green.shade700,
//       elevation: 4,
//     ),
//     body: SingleChildScrollView(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           // Title Banner
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.green.shade100,
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   blurRadius: 6,
//                   offset: const Offset(0, 3),
//                 )
//               ],
//             ),
//             child: Column(
//               children: [
//                 Text(
//                   title,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     fontSize: 26,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text(
//                   "This section will soon have exciting features!",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.black54),
//                 ),
//               ],
//             ),
//           ),
//
//           const SizedBox(height: 30),
//
//           // Feature Preview
//           Card(
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//             elevation: 4,
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 children: const [
//                   Icon(Icons.construction, size: 50, color: Colors.orange),
//                   SizedBox(height: 12),
//                   Text(
//                     "🚧 Work in Progress",
//                     style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87),
//                   ),
//                   SizedBox(height: 8),
//                   Text(
//                     "We’re building something useful here.\nStay tuned for upcoming updates!",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(fontSize: 15, color: Colors.black87),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 30),
//
//           // Suggested Coming Soon Features
//           const Align(
//             alignment: Alignment.centerLeft,
//             child: Text(
//               "✨ Coming Soon:",
//               style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87),
//             ),
//           ),
//           const SizedBox(height: 12),
//           Column(
//             children: [
//               _comingSoonItem(Icons.people, "Community Discussions"),
//               _comingSoonItem(Icons.poll, "Polls & Surveys"),
//               _comingSoonItem(Icons.leaderboard, "Leaderboard Challenges"),
//               _comingSoonItem(Icons.book, "Learning Resources"),
//             ],
//           ),
//
//           const SizedBox(height: 40),
//
//           // Motivational Quote
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.green.shade400, Colors.green.shade700],
//               ),
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: const Text(
//               "“The future belongs to those who grow it 🌱”",
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// Widget _comingSoonItem(IconData icon, String text) {
//   return ListTile(
//     leading: Icon(icon, color: Colors.green.shade700),
//     title: Text(
//       text,
//       style: const TextStyle(
//           fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
//     ),
//     trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
//   );
// }

