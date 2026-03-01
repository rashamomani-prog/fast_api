import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/user_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();

  UserModel? _user;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    final data = await _apiService.getUserData();
    setState(() {
      _user = data;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("الصفحة الرئيسية"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.logout),
            tooltip: "تسجيل الخروج",
          )
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _user == null
          ? const Center(child: Text("فشل تحميل بيانات المستخدم"))
          : Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person, size: 100, color: Colors.yellow),
              const SizedBox(height: 20),

              Text(
                "أهلاً بك: ${_user!.username}",
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                "الإيميل: ${_user!.email}",
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 40),

              ElevatedButton.icon(
                onPressed: () async {
                  bool success = await _apiService.deleteUser(_user!.id);
                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("تم حذف الحساب بنجاح")),
                    );
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(Icons.delete, color: Colors.white),
                label: const Text("حذف الحساب", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size(200, 50),
                ),
              ),

              const SizedBox(height: 15),

              OutlinedButton.icon(
                onPressed: () {
                  print("فتح واجهة التعديل للمستخدم: ${_user!.id}");
                },
                icon: const Icon(Icons.edit),
                label: const Text("تعديل البيانات"),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}