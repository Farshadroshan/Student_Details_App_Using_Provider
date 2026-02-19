import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_details_provider/provider/student_provider.dart';
import 'package:student_details_provider/provider/ui_provider.dart';
import 'package:student_details_provider/screens/add_and_update_student_screen.dart';
import 'package:student_details_provider/widget/home_screen_grid_view.dart';
import 'package:student_details_provider/widget/home_screen_list_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Consumer<UiProvider>(
          builder: (context, uiProvider, child) {
            return uiProvider.isSearching
                ? TextField(
                    controller: searchController,
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: 'Search by name',
                      border: InputBorder.none,
                    ),
                    onChanged: (value) {
                      context.read<StudentProvider>().searchStudents(value);
                    },
                  )
                : const Text(
                    "Student Details Using Provider",
                    style: TextStyle(fontWeight: FontWeight.bold)
                  );
          },
        ),
        actions: [
          Consumer<UiProvider>(
            builder: (context, uiProvider, child) {
              return IconButton(
                onPressed: () {
                  uiProvider.toggleSearch();

                  if (!uiProvider.isSearching) {
                    searchController.clear();
                    context.read<StudentProvider>().clearSearch();
                  }
                },
                icon: Icon(uiProvider.isSearching ? Icons.close : Icons.search),
              );
            },
          ),
          Consumer<UiProvider>(
            builder: (context, uiProvider, child) {
              return IconButton(
                onPressed: () {
                  uiProvider.toggleView();
                },
                icon: Icon(
                  uiProvider.isGrid ? Icons.list : Icons.grid_view_rounded,
                ),
              );
            },
          ),
        ],
      ),

      body: Consumer<UiProvider>(
        builder: (context, uiProvider, child) {
          return uiProvider.isGrid ? BuildGridView() : BuildListView();
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddAndUpdateStudentScreen(isEdit: false),
            ),
          );
        },
        label: const Text('Add Student', style: TextStyle(color: Colors.black)),
        icon: const Icon(Icons.add, color: Colors.black),
        backgroundColor: Colors.blueAccent.shade100,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}
