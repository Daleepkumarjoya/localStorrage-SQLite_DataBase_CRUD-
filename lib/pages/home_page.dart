// ignore_for_file: strict_top_level_inference, avoid_print

import 'package:flutter/material.dart';
import 'package:local_storage_flutter/data/local/data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  late List<Map<String, dynamic>> allTables = [];
  DBHelper? dbHelper;
  @override
  void initState() {
    super.initState();
    dbHelper = DBHelper.getInstance();
    loadData();
  }

  Future<void> loadData() async {
    allTables = await dbHelper!.getAllTables();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Local Data Base"),
        centerTitle: true,
        titleTextStyle: TextStyle(color: Colors.white),
      ),
      body: allTables.isNotEmpty
          ? ListView.builder(
              itemCount: allTables.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(top: 10, right: 10, left: 10),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height / 7,
                    child: Card(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsetsGeometry.only(left: 10),
                            child: CircleAvatar(
                              radius: 10,
                              backgroundColor: Colors.blue,
                              child: Text(
                                "${index + 1}",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                allTables[index][DBHelper.Column_Title],
                                style: TextStyle(color: Colors.blue),
                              ),
                              Text(
                                allTables[index][DBHelper.Column_Descritpion],
                                style: TextStyle(color: Colors.blue),
                              ),
                              Text(
                                allTables[index][DBHelper.Column_email],
                                style: TextStyle(color: Colors.blue),
                              ),
                              Text(
                                "Age: ${allTables[index][DBHelper.Column_age]}",
                                style: TextStyle(color: Colors.blue),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (context) {
                                      titleController.text =
                                          allTables[index][DBHelper
                                              .Column_Title];
                                      descController.text =
                                          allTables[index][DBHelper
                                              .Column_Descritpion];
                                      emailController.text =
                                          allTables[index][DBHelper
                                              .Column_email];
                                      ageController.text =
                                          allTables[index][DBHelper.Column_age];
                                      var id =
                                          allTables[index][DBHelper.Column_id];
                                      return myBottomShet(
                                        isUpdate: true,
                                        id: id,
                                      );
                                    },
                                  );
                                },
                                icon: Icon(Icons.edit, color: Colors.blue),
                              ),
                              IconButton(
                                onPressed: () async {
                                  bool check = await dbHelper!.deleteTables(
                                    id: allTables[index][DBHelper.Column_id],
                                  );
                                  if (check) {
                                    loadData();
                                  }
                                },
                                icon: Icon(Icons.delete, color: Colors.blue),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            )
          : Center(child: Text("No Data is Available",style: TextStyle(color: Colors.blue,fontSize: 20),)),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () async {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return myBottomShet();
            },
          );
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  customTextField(
    TextEditingController myController,
    String hintText,
    String labelText,
  ) {
    return TextField(
      controller: myController,
      style: TextStyle(color: Colors.blue),
      cursorColor: Colors.blue,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.blue),
        labelStyle: TextStyle(color: Colors.blue),
        label: Text(labelText),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue),
        ),
      ),
    );
  }

  customTextButton(String buttonName, bool isUpdate,id) {
    return Expanded(
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
            side: BorderSide(color: Colors.blue),
          ),
        ),
        onPressed: () async {
          var title = titleController.text;
          var desc = descController.text;
          var email = emailController.text;
          var age = ageController.text;
          if (buttonName == "Cancil") {
            Navigator.pop(context);
          } else {
            if (title.isNotEmpty &
                desc.isNotEmpty &
                email.isNotEmpty &
                age.isNotEmpty) {
              bool check = isUpdate
                  ? await dbHelper!.updateTable(
                      title: title,
                      desc: desc,
                      age: age,
                      email: email, id: id,
                    )
                  : await dbHelper!.addTable(
                      title: title,
                      desc: desc,
                      age: age,
                      email: email,
                    );
              if (check) {
                loadData();
              }
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.blue,
                  content: Text(
                    "Please Fill All the Fields",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              );
            }
            titleController.clear();
            descController.clear();
            emailController.clear();
            ageController.clear();
            Navigator.pop(context);
          }
        },
        child: Text(buttonName, style: TextStyle(color: Colors.blue)),
      ),
    );
  }

  Widget myBottomShet({bool isUpdate = false,int id = 0}) {
    return Container(
      padding: EdgeInsets.all(10),
      width: double.infinity,
      child: Column(
        children: [
          Text(
            isUpdate ? "Update Table" : "Add Table",
            style: TextStyle(
              fontSize: 25,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          customTextField(titleController, "Enter Your Title Please", "Title"),
          SizedBox(height: 10),
          customTextField(
            descController,
            "Enter Your Description Please",
            "Description",
          ),
          SizedBox(height: 10),
          customTextField(emailController, "Enter Your Email Please", "Email"),
          SizedBox(height: 10),
          customTextField(ageController, "Enter Your Age Please", "Age"),
          SizedBox(height: 20),
          Row(
            children: [
              customTextButton(isUpdate ? "Update table" : "Add", isUpdate,id),
              SizedBox(width: 10),
              customTextButton("Cancil", isUpdate,id),
            ],
          ),
        ],
      ),
    );
  }
}
