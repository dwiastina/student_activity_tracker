import 'package:flutter/material.dart';
import 'models/activity_model.dart';
import 'profile_page.dart';
import 'activity_detail_page.dart';
import 'add_activity_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Activity> activities = [];
  String searchQuery = "";

  void toggleCompletion(int index) {
    setState(() {
      activities[index].isCompleted = !activities[index].isCompleted;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredActivities = activities
        .where(
          (a) =>
              a.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
              a.category.toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Activity Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari aktivitas...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (v) => setState(() => searchQuery = v),
            ),
          ),

          if (filteredActivities.isEmpty)
            const Expanded(
              child: Center(child: Text("Tidak ada aktivitas ditemukan.")),
            )
          else
            Expanded(
              child: ListView.builder(
                itemCount: filteredActivities.length,
                itemBuilder: (context, index) {
                  final activity = filteredActivities[index];
                  final realIndex = activities.indexOf(activity);
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: ListTile(
                      leading: IconButton(
                        icon: Icon(
                          activity.isCompleted
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: activity.isCompleted
                              ? const Color.fromARGB(255, 54, 16, 145)
                              : const Color.fromARGB(255, 11, 9, 9),
                        ),
                        onPressed: () => toggleCompletion(realIndex),
                      ),
                      title: Text(
                        activity.name,
                        style: TextStyle(
                          decoration: activity.isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      subtitle: Text(
                        '${activity.category} • ${activity.statusText}',
                        style: TextStyle(
                          color: activity.isCompleted
                              ? Colors.green
                              : Colors.grey[700],
                        ),
                      ),
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ActivityDetailPage(activity: activity),
                          ),
                        );

                        if (result == 'delete') {
                          setState(() => activities.remove(activity));
                        }
                      },
                    ),
                  );
                },
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newActivity = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddActivityPage()),
          );
          if (newActivity != null && newActivity is Activity) {
            setState(() => activities.add(newActivity));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
