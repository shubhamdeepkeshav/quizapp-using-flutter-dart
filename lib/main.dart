import 'package:flutter/material.dart';

void main() {
  runApp(QuizApp());
}

// ---------------- UPDATED COLOR THEME DEFINITIONS ----------------
final Color primaryColor = Colors.indigo.shade700; // Deep Indigo
final Color accentColor = Colors.amber.shade600; // Vibrant Amber
final Color backgroundColor = Colors.grey.shade100; // Light Grey
final Color textColor = Colors.indigo.shade900; // Darker Indigo for text
final Color errorColor = Colors.red.shade700;
final Color lightColor = Colors.white;

// ---------------- USER DATA CLASS ----------------
// DUMMY User Class to represent the logged-in user
class User {
  final String name;
  final String email;
  final String joinDate;
  final int quizzesCompleted;
  final int streak;

  User({
    required this.name,
    required this.email,
    this.joinDate = "Jan 2024",
    this.quizzesCompleted = 42,
    this.streak = 15,
  });
}

// ---------------- MAIN APP (CORRECTED) ----------------
class QuizApp extends StatelessWidget {
  // Simulate a logged-in user
  final User currentUser = User(
    name: "Aman Sharma",
    email: "aman.sharma@quizapp.com",
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Quiz App",
      theme: ThemeData(
        primaryColor: primaryColor,
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: backgroundColor,
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: accentColor,
          foregroundColor: Colors.white,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: lightColor,
          titleTextStyle: TextStyle(
            color: lightColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: lightColor),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: lightColor,
            textStyle: TextStyle(fontSize: 16),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: primaryColor,
            textStyle: TextStyle(fontSize: 16),
          ),
        ),
        // ------------------ FIX IS HERE ------------------
        cardTheme: CardThemeData( // Changed CardTheme to CardThemeData
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        // -------------------------------------------------
        listTileTheme: ListTileThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      home: LoginPage(currentUser: currentUser),
    );
  }
}
// ---------------- LOGIN PAGE (Updated Colors) ----------------
class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final User currentUser;

  LoginPage({required this.currentUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor, // Use new background color
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.quiz, size: 100, color: primaryColor),
              SizedBox(height: 20),
              Text(
                "Welcome to Quiz App",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: textColor, // Use new text color
                ),
              ),
              SizedBox(height: 20),
              _buildTextField("Email", Icons.email, emailController),
              SizedBox(height: 12),
              _buildTextField("Password", Icons.lock, passwordController, obscure: true),
              SizedBox(height: 20),
              ElevatedButton(
                style: Theme.of(context).elevatedButtonTheme.style!.copyWith(
                  minimumSize: MaterialStateProperty.all(Size(double.infinity, 45)),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                      context, MaterialPageRoute(builder: (_) => HomePage(currentUser: currentUser)));
                },
                child: Text("Login"),
              ),
              SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SignUpPage(currentUser: currentUser)),
                  );
                },
                child: Text(
                  "Don't have an account? Sign Up",
                  style: TextStyle(color: primaryColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, TextEditingController controller,
      {bool obscure = false}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: primaryColor),
        filled: true,
        fillColor: lightColor, // White for text fields
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: accentColor, width: 2.0),
        ),
      ),
    );
  }
}

// ---------------- SIGN UP PAGE (Updated Colors) ----------------
class SignUpPage extends StatelessWidget {
  final User currentUser;
  SignUpPage({required this.currentUser});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  Widget _buildTextField(String label, IconData icon, TextEditingController controller,
      {bool obscure = false}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: primaryColor),
        filled: true,
        fillColor: lightColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: accentColor, width: 2.0),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up"),
        backgroundColor: primaryColor,
        iconTheme: IconThemeData(color: lightColor),
      ),
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            _buildTextField("Full Name", Icons.person, nameController),
            SizedBox(height: 12),
            _buildTextField("Email", Icons.email, emailController),
            SizedBox(height: 12),
            _buildTextField("Password", Icons.lock, passwordController, obscure: true),
            SizedBox(height: 12),
            _buildTextField("Confirm Password", Icons.lock, confirmPasswordController, obscure: true),
            SizedBox(height: 20),
            ElevatedButton(
              style: Theme.of(context).elevatedButtonTheme.style!.copyWith(
                minimumSize: MaterialStateProperty.all(Size(double.infinity, 45)),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (_) => HomePage(currentUser: currentUser)));
              },
              child: Text("Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- UPDATED HOME PAGE (FAB FIX AND DEFAULT GRID VIEW) ----------------
class HomePage extends StatefulWidget {
  final User currentUser;
  HomePage({required this.currentUser});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  bool isDarkMode = false;

  // State to toggle between ListView and GridView for the main content
  bool isListView = false; // Set to false for default Grid View

  // DUMMY Data for Subjects
  final List<Map<String, String>> subjects = [
    {"title": "General Knowledge", "desc": "World history, geography, science", "icon": "public"},
    {"title": "Machine Learning", "desc": "Algorithms, regression, classification", "icon": "memory"},
    {"title": "Mobile App Dev", "desc": "Build Android & iOS apps", "icon": "phone_android"},
    {"title": "UI/UX Design", "desc": "Design interfaces", "icon": "design_services"},
    {"title": "Business Analytics", "desc": "Data analysis, KPIs", "icon": "analytics"},
    {"title": "Python", "desc": "Programming language", "icon": "code"},
    {"title": "Math", "desc": "Algebra & Calculus", "icon": "calculate"},
    {"title": "Science", "desc": "Physics, Chemistry, Biology", "icon": "science"},
    {"title": "History", "desc": "Ancient to modern", "icon": "history_edu"},
    {"title": "Geography", "desc": "World & maps", "icon": "public"},
  ];

  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      // Call buildHomePage here to initialize the Home tab content
      buildHomePage(),
      ProfilePage(currentUser: widget.currentUser, isDarkMode: isDarkMode, toggleDarkMode: toggleDarkMode),
      SettingsPage(isDarkMode: isDarkMode, toggleDarkMode: toggleDarkMode),
    ];
  }

  void toggleDarkMode(bool val) {
    setState(() {
      isDarkMode = val;
      // Rebuild pages to reflect dark mode
      _pages = [
        buildHomePage(),
        ProfilePage(currentUser: widget.currentUser, isDarkMode: isDarkMode, toggleDarkMode: toggleDarkMode),
        SettingsPage(isDarkMode: isDarkMode, toggleDarkMode: toggleDarkMode),
      ];
    });
  }

  IconData getIcon(String name) {
    switch (name) {
      case "public": return Icons.public;
      case "memory": return Icons.memory;
      case "phone_android": return Icons.phone_android;
      case "design_services": return Icons.design_services;
      case "analytics": return Icons.analytics;
      case "code": return Icons.code;
      case "calculate": return Icons.calculate;
      case "science": return Icons.science;
      case "history_edu": return Icons.history_edu;
      default: return Icons.book;
    }
  }

  @override
  Widget build(BuildContext context) {
    Color navBarColor = isDarkMode ? Colors.indigo.shade900 : primaryColor;
    Color navSelectedItemColor = accentColor;
    Color navUnselectedItemColor = isDarkMode ? Colors.grey.shade400 : Colors.indigo.shade200;

    return Scaffold(
      // The main Scaffold's body shows the currently selected page/tab
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: navBarColor,
        selectedItemColor: navSelectedItemColor,
        unselectedItemColor: navUnselectedItemColor,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }

  Widget buildHomePage() {
    Color homeBgColor = isDarkMode ? Colors.grey.shade900 : backgroundColor;
    Color tileColor = isDarkMode ? Colors.indigo.shade800 : lightColor;
    Color homeTextColor = isDarkMode ? lightColor : textColor;
    Color iconColor = isDarkMode ? accentColor : primaryColor;
    Color boxShadowColor = isDarkMode ? Colors.transparent : Colors.grey.shade300;

    // This Scaffold contains the FAB, and its state is managed by the _HomePageState
    return Scaffold(
      appBar: AppBar(
        title: Text("Choose Subject"),
        backgroundColor: primaryColor,
      ),
      backgroundColor: homeBgColor,

      drawer: _buildDrawer(homeTextColor, iconColor, tileColor),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              isListView ? "All Subjects (List View)" : "All Subjects (Grid View)",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: homeTextColor,
              ),
            ),
          ),

          // Main Content: Toggles between ListView and GridView using isListView
          Expanded(
            child: isListView
                ? _buildListView(tileColor, homeTextColor, iconColor)
                : _buildGridView(tileColor, homeTextColor, iconColor, boxShadowColor),
          ),
        ],
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // This setState call is crucial for the FAB to work.
          // It rebuilds buildHomePage() and toggles the view.
          setState(() {
            isListView = !isListView;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(isListView ? "Switched to List View" : "Switched to Grid View", style: TextStyle(color: lightColor)),
              backgroundColor: primaryColor,
              duration: Duration(seconds: 1),
            ),
          );
        },
        // Icon changes dynamically: if currently in list view (isListView=true), show grid icon.
        child: Icon(isListView ? Icons.grid_view : Icons.list, color: lightColor),
        tooltip: isListView ? 'Switch to Grid View' : 'Switch to List View',
        backgroundColor: accentColor,
      ),
    );
  }

  // --- Drawer Widget (Remains the same) ---
  Widget _buildDrawer(Color homeTextColor, Color iconColor, Color tileColor) {
    return Drawer(
      child: Container(
        color: isDarkMode ? Colors.indigo.shade900 : lightColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: primaryColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                      radius: 30,
                      backgroundColor: accentColor,
                      child: Text(widget.currentUser.name[0], style: TextStyle(fontSize: 30, color: lightColor))),
                  SizedBox(height: 8),
                  Text(widget.currentUser.name, style: TextStyle(color: lightColor, fontSize: 16)),
                  Text(widget.currentUser.email, style: TextStyle(color: lightColor.withOpacity(0.7), fontSize: 12)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Quick Select Subjects:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: homeTextColor.withOpacity(0.8))),
            ),
            ...subjects.map((sub) {
              return ListTile(
                leading: Icon(getIcon(sub["icon"]!), color: iconColor),
                title: Text(sub["title"]!, style: TextStyle(color: homeTextColor)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => QuizScreen(subject: sub["title"]!)),
                  );
                },
              );
            }).toList(),
            Divider(color: isDarkMode ? Colors.grey.shade700 : Colors.grey.shade300),
            ListTile(
              leading: Icon(Icons.settings, color: primaryColor),
              title: Text("Settings", style: TextStyle(color: primaryColor)),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _currentIndex = 2;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  // --- Main Content: ListView (Remains the same) ---
  Widget _buildListView(Color tileColor, Color homeTextColor, Color iconColor) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 10.0),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        var sub = subjects[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Card(
            color: tileColor,
            elevation: 3,
            shape: Theme.of(context).cardTheme.shape,
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Icon(getIcon(sub["icon"]!), size: 30, color: iconColor),
              title: Text(sub["title"]!, style: TextStyle(fontWeight: FontWeight.bold, color: homeTextColor)),
              subtitle: Text(sub["desc"]!, style: TextStyle(color: homeTextColor.withOpacity(0.8))),
              trailing: Icon(Icons.arrow_forward_ios, size: 16, color: iconColor),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => QuizScreen(subject: sub["title"]!)),
                );
              },
            ),
          ),
        );
      },
    );
  }

  // --- Main Content: GridView (Remains the same) ---
  Widget _buildGridView(Color tileColor, Color homeTextColor, Color iconColor, Color boxShadowColor) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: GridView.builder(
        itemCount: subjects.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.0,
        ),
        itemBuilder: (context, index) {
          var sub = subjects[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => QuizScreen(subject: sub["title"]!)),
              );
            },
            child: Card(
              shape: Theme.of(context).cardTheme.shape,
              elevation: 4,
              shadowColor: boxShadowColor,
              color: tileColor,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(getIcon(sub["icon"]!), size: 40, color: iconColor),
                    SizedBox(height: 8),
                    Text(sub["title"]!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: homeTextColor)),
                    SizedBox(height: 4),
                    Text(sub["desc"]!,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 12, color: homeTextColor.withOpacity(0.7))),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
// ---------------- PROFILE PAGE (Updated Colors) ----------------
class ProfilePage extends StatelessWidget {
  final User currentUser;
  final bool isDarkMode;
  final Function(bool) toggleDarkMode;

  ProfilePage({required this.currentUser, required this.isDarkMode, required this.toggleDarkMode});

  void _handleLogout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginPage(currentUser: currentUser)),
          (Route<dynamic> route) => false,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Logged out successfully.", style: TextStyle(color: lightColor)),
        backgroundColor: primaryColor,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Color profTextColor = isDarkMode ? lightColor : textColor;
    Color tileColor = isDarkMode ? Colors.indigo.shade800 : lightColor;
    Color cardColor = isDarkMode ? Colors.indigo.shade800 : lightColor;
    Color bgColor = isDarkMode ? Colors.grey.shade900 : backgroundColor;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text("My Profile"),
        backgroundColor: primaryColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            Container(
              padding: EdgeInsets.only(top: 30, bottom: 20),
              color: isDarkMode ? Colors.indigo.shade900 : primaryColor, // Darker indigo for dark mode header
              width: double.infinity,
              child: Column(
                children: [
                  CircleAvatar(
                      radius: 50,
                      backgroundColor: accentColor,
                      child: Text(
                        currentUser.name[0], // First letter of name
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: lightColor),
                      )),
                  SizedBox(height: 12),
                  Text(currentUser.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: lightColor)),
                  SizedBox(height: 4),
                  Text(currentUser.email, style: TextStyle(fontSize: 15, color: lightColor.withOpacity(0.7))),
                ],
              ),
            ),

            // User Stats Card
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                color: cardColor,
                elevation: Theme.of(context).cardTheme.elevation,
                shape: Theme.of(context).cardTheme.shape,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatColumn("Quizzes", currentUser.quizzesCompleted.toString(), Icons.check_circle, accentColor, profTextColor),
                      _buildStatColumn("Streak", currentUser.streak.toString(), Icons.local_fire_department, Colors.orange.shade700, profTextColor),
                      _buildStatColumn("Member Since", currentUser.joinDate, Icons.calendar_today, primaryColor, profTextColor),
                    ],
                  ),
                ),
              ),
            ),

            // Profile Options
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  _buildProfileOption(
                    context,
                    title: "Edit Personal Info",
                    icon: Icons.edit,
                    color: accentColor,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Open Edit Info Page", style: TextStyle(color: lightColor)), backgroundColor: primaryColor));
                    },
                    isDarkMode: isDarkMode,
                  ),
                  _buildProfileOption(
                    context,
                    title: "Change Password",
                    icon: Icons.lock_reset,
                    color: primaryColor,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Open Change Password Page", style: TextStyle(color: lightColor)), backgroundColor: primaryColor));
                    },
                    isDarkMode: isDarkMode,
                  ),
                  _buildProfileOption(
                    context,
                    title: "Quiz History",
                    icon: Icons.history,
                    color: Colors.orange.shade700,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Open Quiz History Page", style: TextStyle(color: lightColor)), backgroundColor: primaryColor));
                    },
                    isDarkMode: isDarkMode,
                  ),
                  SizedBox(height: 20),
                  // Logout Button
                  ListTile(
                    tileColor: tileColor,
                    shape: Theme.of(context).listTileTheme.shape,
                    leading: Icon(Icons.logout, color: errorColor),
                    title: Text("Logout", style: TextStyle(fontSize: 18, color: errorColor, fontWeight: FontWeight.bold)),
                    trailing: Icon(Icons.arrow_forward_ios, color: errorColor, size: 16),
                    onTap: () => _handleLogout(context),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String label, String value, IconData icon, Color color, Color profTextColor) {
    return Column(
      children: [
        Icon(icon, size: 30, color: color),
        SizedBox(height: 5),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: profTextColor)),
        Text(label, style: TextStyle(fontSize: 12, color: profTextColor.withOpacity(0.7))),
      ],
    );
  }

  Widget _buildProfileOption(BuildContext context, {required String title, required IconData icon, required Color color, required VoidCallback onTap, required bool isDarkMode}) {
    Color tileColor = isDarkMode ? Colors.indigo.shade800 : lightColor;
    Color textColor = isDarkMode ? lightColor : primaryColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ListTile(
        tileColor: tileColor,
        shape: Theme.of(context).listTileTheme.shape,
        leading: Icon(icon, color: color),
        title: Text(title, style: TextStyle(fontSize: 16, color: textColor)),
        trailing: Icon(Icons.arrow_forward_ios, color: textColor.withOpacity(0.6), size: 16),
        onTap: onTap,
      ),
    );
  }
}

// ---------------- SETTINGS PAGE (Updated Colors) ----------------
class SettingsPage extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) toggleDarkMode;
  SettingsPage({required this.isDarkMode, required this.toggleDarkMode});

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    Color settTextColor = widget.isDarkMode ? lightColor : textColor;
    Color tileColor = widget.isDarkMode ? Colors.indigo.shade800 : lightColor;
    Color dividerColor = widget.isDarkMode ? Colors.grey.shade700 : Colors.grey.shade300;
    Color bgColor = widget.isDarkMode ? Colors.grey.shade900 : backgroundColor;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(title: Text("Settings"), backgroundColor: primaryColor),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Theme Section
            _buildSectionHeader("Appearance", settTextColor),
            _buildTile(
              tileColor: tileColor,
              leading: Icon(Icons.dark_mode, color: primaryColor),
              title: Text("Dark Mode", style: TextStyle(fontSize: 16, color: settTextColor)),
              trailing: Switch(
                value: widget.isDarkMode,
                onChanged: widget.toggleDarkMode,
                activeColor: accentColor,
              ),
            ),
            Divider(color: dividerColor),

            // Notifications Section
            _buildSectionHeader("Preferences", settTextColor),
            _buildTile(
              tileColor: tileColor,
              leading: Icon(Icons.notifications, color: primaryColor),
              title: Text("Enable Notifications", style: TextStyle(fontSize: 16, color: settTextColor)),
              trailing: Switch(
                value: _notificationsEnabled,
                onChanged: (val) {
                  setState(() {
                    _notificationsEnabled = val;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Notifications ${val ? 'Enabled' : 'Disabled'}", style: TextStyle(color: lightColor)), backgroundColor: primaryColor));
                },
                activeColor: accentColor,
              ),
            ),
            _buildTile(
              tileColor: tileColor,
              leading: Icon(Icons.language, color: primaryColor),
              title: Text("Language", style: TextStyle(fontSize: 16, color: settTextColor)),
              trailing: Text("English >", style: TextStyle(color: settTextColor.withOpacity(0.6))),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Language Selector Opened", style: TextStyle(color: lightColor)), backgroundColor: primaryColor)),
            ),
            Divider(color: dividerColor),

            // App Info Section
            _buildSectionHeader("About App", settTextColor),
            _buildTile(
              tileColor: tileColor,
              leading: Icon(Icons.info, color: primaryColor),
              title: Text("About Quiz App", style: TextStyle(fontSize: 16, color: settTextColor)),
              onTap: () => showAboutDialog(
                context: context,
                applicationName: "Quiz App",
                applicationVersion: "1.0.0",
                children: [Text("A fun app to test your knowledge in various subjects.", style: TextStyle(color: settTextColor))],
              ),
            ),
            _buildTile(
              tileColor: tileColor,
              leading: Icon(Icons.help, color: primaryColor),
              title: Text("Help & Support", style: TextStyle(fontSize: 16, color: settTextColor)),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Opening Help Page", style: TextStyle(color: lightColor)), backgroundColor: primaryColor)),
            ),
            _buildTile(
              tileColor: tileColor,
              leading: Icon(Icons.policy, color: primaryColor),
              title: Text("Privacy Policy", style: TextStyle(fontSize: 16, color: settTextColor)),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Opening Policy Link", style: TextStyle(color: lightColor)), backgroundColor: primaryColor)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0, left: 4.0),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: color.withOpacity(0.7),
        ),
      ),
    );
  }

  Widget _buildTile({required Widget title, Widget? leading, Widget? trailing, VoidCallback? onTap, required Color tileColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: ListTile(
        tileColor: tileColor,
        shape: Theme.of(context).listTileTheme.shape,
        leading: leading,
        title: title,
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}

// ---------------- QUIZ SCREEN (Updated Colors) ----------------
class QuizScreen extends StatefulWidget {
  final String subject;
  QuizScreen({required this.subject});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQ = 0;
  int score = 0;

  final Map<String, List<Map<String, Object>>> quizData = {
    "General Knowledge": [
      {"q": "Who is the Father of Nation (India)?", "options": ["Gandhi", "Nehru", "Patel", "Bose"], "a": "Gandhi"},
      {"q": "National animal of India?", "options": ["Tiger", "Lion", "Elephant", "Leopard"], "a": "Tiger"},
      {"q": "Capital of France?", "options": ["London", "Paris", "Berlin", "Rome"], "a": "Paris"},
      {"q": "Largest ocean on Earth?", "options": ["Atlantic", "Indian", "Pacific", "Arctic"], "a": "Pacific"},
      {"q": "First Prime Minister of India?", "options": ["Gandhi", "Nehru", "Patel", "Ambedkar"], "a": "Nehru"},
      {"q": "Who invented Telephone?", "options": ["Edison", "Graham Bell", "Tesla", "Newton"], "a": "Graham Bell"},
      {"q": "Fastest land animal?", "options": ["Cheetah", "Horse", "Tiger", "Leopard"], "a": "Cheetah"},
      {"q": "National flower of India?", "options": ["Rose", "Lotus", "Sunflower", "Jasmine"], "a": "Lotus"},
      {"q": "How many continents?", "options": ["5", "6", "7", "8"], "a": "7"},
      {"q": "Which gas do plants release?", "options": ["Oxygen", "Carbon Dioxide", "Nitrogen", "Hydrogen"], "a": "Oxygen"},
    ],
    "Machine Learning": [
      {"q": "ML stands for?", "options": ["Mobile Learning", "Machine Learning", "Meta Learning", "Mega Learning"], "a": "Machine Learning"},
      {"q": "Which algorithm is supervised?", "options": ["K-Means", "Linear Regression", "PCA", "Apriori"], "a": "Linear Regression"},
      {"q": "CNN is used for?", "options": ["Images", "Text", "Numbers", "Graphs"], "a": "Images"},
      {"q": "Which is unsupervised?", "options": ["Regression", "K-Means", "Decision Tree", "Naive Bayes"], "a": "K-Means"},
      {"q": "Overfitting happens due to?", "options": ["Too much training", "Less data", "Bias", "Noise"], "a": "Too much training"},
      {"q": "PCA is used for?", "options": ["Classification", "Clustering", "Dimensionality Reduction", "Prediction"], "a": "Dimensionality Reduction"},
      {"q": "Which library is popular for ML in Python?", "options": ["NumPy", "TensorFlow", "Django", "Flask"], "a": "TensorFlow"},
      {"q": "Which is reinforcement learning?", "options": ["Rewards", "Labels", "Features", "Targets"], "a": "Rewards"},
      {"q": "Which algorithm is for classification?", "options": ["KNN", "K-Means", "PCA", "SVD"], "a": "KNN"},
      {"q": "Who is father of ML?", "options": ["Arthur Samuel", "Turing", "Newton", "Einstein"], "a": "Arthur Samuel"},
    ],
    "Mobile App Dev": [
      {"q": "Which language is used in Flutter?", "options": ["Java", "Kotlin", "Dart", "Swift"], "a": "Dart"},
      {"q": "Android's official IDE?", "options": ["Eclipse", "Android Studio", "VS Code", "Xcode"], "a": "Android Studio"},
      {"q": "iOS development language?", "options": ["Java", "Swift", "Kotlin", "Python"], "a": "Swift"},
      {"q": "Which is cross-platform?", "options": ["Flutter", "Java", "Kotlin", "Objective-C"], "a": "Flutter"},
      {"q": "Hot reload is feature of?", "options": ["React", "Flutter", "Vue", "Angular"], "a": "Flutter"},
      {"q": "Which is layout widget in Flutter?", "options": ["Container", "Column", "Row", "All of these"], "a": "All of these"},
      {"q": "Stateful widget maintains?", "options": ["State", "Color", "Size", "Text"], "a": "State"},
      {"q": "Stateless widget is?", "options": ["Immutable", "Mutable", "Dynamic", "None"], "a": "Immutable"},
      {"q": "Which is official Flutter language?", "options": ["Dart", "Java", "Kotlin", "Swift"], "a": "Dart"},
      {"q": "Flutter is developed by?", "options": ["Apple", "Google", "Microsoft", "Facebook"], "a": "Google"},
    ],
    "UI/UX Design": [
      {"q": "What does UX stand for?", "options": ["User Experience", "User Exchange", "Universal Experience", "User Experiment"], "a": "User Experience"},
      {"q": "UI stands for?", "options": ["User Interface", "Universal Interface", "User Interaction", "User Input"], "a": "User Interface"},
      {"q": "Wireframe is?", "options": ["Layout", "Code", "Color Scheme", "Animation"], "a": "Layout"},
      {"q": "Good UX improves?", "options": ["User Satisfaction", "Revenue", "Speed", "Cost"], "a": "User Satisfaction"},
      {"q": "Which is color theory principle?", "options": ["Complementary", "Font Size", "Padding", "Margin"], "a": "Complementary"},
      {"q": "What is prototype?", "options": ["Working model", "Final App", "Code", "Database"], "a": "Working model"},
      {"q": "Typography deals with?", "options": ["Fonts", "Colors", "Layouts", "Navigation"], "a": "Fonts"},
      {"q": "Accessibility means?", "options": ["Ease of use for everyone", "Speed", "Code Quality", "Animation"], "a": "Ease of use for everyone"},
      {"q": "Responsive design adapts to?", "options": ["Screen size", "User", "Network", "Server"], "a": "Screen size"},
      {"q": "UX research helps to?", "options": ["Understand Users", "Code", "Design Database", "Marketing"], "a": "Understand Users"},
    ],
    "Business Analytics": [
      {"q": "BA stands for?", "options": ["Business Analysis", "Business Analytics", "Basic Analysis", "Banking Analytics"], "a": "Business Analytics"},
      {"q": "Which tool is for data visualization?", "options": ["Excel", "Power BI", "Tableau", "All"], "a": "All"},
      {"q": "KPI means?", "options": ["Key Performance Indicator", "Knowledge Process Index", "Key Product Insight", "Key Profit Indicator"], "a": "Key Performance Indicator"},
      {"q": "Descriptive analytics shows?", "options": ["Past data", "Future data", "Prediction", "Errors"], "a": "Past data"},
      {"q": "Predictive analytics shows?", "options": ["Future trends", "Past trends", "Errors", "KPI"], "a": "Future trends"},
      {"q": "Regression is used for?", "options": ["Prediction", "Classification", "Clustering", "Sorting"], "a": "Prediction"},
      {"q": "Which chart shows trend over time?", "options": ["Line chart", "Pie chart", "Bar chart", "Histogram"], "a": "Line chart"},
      {"q": "Big Data refers to?", "options": ["Large volume of data", "Small data", "Structured only", "None"], "a": "Large volume of data"},
      {"q": "Data cleaning is?", "options": ["Removing errors", "Adding errors", "Prediction", "Sorting"], "a": "Removing errors"},
      {"q": "Decision Tree is?", "options": ["Algorithm", "Data", "Chart", "Report"], "a": "Algorithm"},
    ],
    "Python": [
      {"q": "Python is?", "options": ["Programming language", "Game", "OS", "Browser"], "a": "Programming language"},
      {"q": "Which is Python IDE?", "options": ["PyCharm", "VS Code", "Notepad", "All"], "a": "All"},
      {"q": "Python developed by?", "options": ["Guido van Rossum", "Linus Torvalds", "Bill Gates", "Steve Jobs"], "a": "Guido van Rossum"},
      {"q": "Python is?", "options": ["High-level", "Low-level", "Assembly", "Machine code"], "a": "High-level"},
      {"q": "Python type?", "options": ["Interpreted", "Compiled", "Both", "None"], "a": "Interpreted"},
      {"q": "Used for web development?", "options": ["Django", "Flask", "Both", "None"], "a": "Both"},
      {"q": "Python file extension?", "options": [".py", ".java", ".cpp", ".c"], "a": ".py"},
      {"q": "Which is Python keyword?", "options": ["def", "class", "if", "All"], "a": "All"},
      {"q": "Mutable data type?", "options": ["List", "Tuple", "String", "Int"], "a": "List"},
      {"q": "Immutable data type?", "options": ["Tuple", "List", "Dict", "Set"], "a": "Tuple"},
    ],
    "Math": [
      {"q": "2+2=?", "options": ["2", "3", "4", "5"], "a": "4"},
      {"q": "5*6=?", "options": ["11", "30", "56", "60"], "a": "30"},
      {"q": "10/2=?", "options": ["2", "5", "10", "20"], "a": "5"},
      {"q": "sqrt(16)?", "options": ["2", "4", "8", "16"], "a": "4"},
      {"q": "Derivative of x^2?", "options": ["x", "2x", "x^2", "None"], "a": "2x"},
      {"q": "Integral of 2x?", "options": ["x^2", "x", "2x", "x^2+C"], "a": "x^2+C"},
      {"q": "Area of circle formula?", "options": ["πr^2", "2πr", "πd", "πr"], "a": "πr^2"},
      {"q": "Hypotenuse of 3-4-5 triangle?", "options": ["3", "4", "5", "6"], "a": "5"},
      {"q": "sin(90°)?", "options": ["0", "1", "-1", "0.5"], "a": "1"},
      {"q": "cos(0°)?", "options": ["0", "1", "-1", "0.5"], "a": "1"},
    ],
    "Science": [
      {"q": "H2O is commonly known as?", "options": ["Oxygen", "Water", "Hydrogen", "Salt"], "a": "Water"},
      {"q": "Light year measures?", "options": ["Time", "Distance", "Speed", "Energy"], "a": "Distance"},
      {"q": "Newton's third law states?", "options": ["F=ma", "Action=Reaction", "Energy=mc^2", "P=mv"], "a": "Action=Reaction"},
      {"q": "Speed of light in vacuum?", "options": ["3x10^8 m/s", "3x10^6 m/s", "3x10^5 km/s", "3x10^7 m/s"], "a": "3x10^8 m/s"},
      {"q": "Atomic number of Hydrogen?", "options": ["1", "2", "3", "0"], "a": "1"},
      {"q": "Force unit is?", "options": ["Newton", "Pascal", "Joule", "Watt"], "a": "Newton"},
      {"q": "Vitamin D helps in?", "options": ["Vision", "Bones", "Blood", "Skin"], "a": "Bones"},
      {"q": "Planet known as Red Planet?", "options": ["Mars", "Venus", "Jupiter", "Saturn"], "a": "Mars"},
      {"q": "Sound travels fastest in?", "options": ["Air", "Water", "Steel", "Vacuum"], "a": "Steel"},
      {"q": "Boiling point of water?", "options": ["100°C", "90°C", "80°C", "120°C"], "a": "100°C"},
    ],
    "History": [
      {"q": "Who was the first President of India?", "options": ["Rajendra Prasad", "Nehru", "Gandhi", "Patel"], "a": "Rajendra Prasad"},
      {"q": "Who founded Maurya Empire?", "options": ["Chandragupta", "Ashoka", "Akbar", "Babur"], "a": "Chandragupta"},
      {"q": "Battle of Plassey was in?", "options": ["1757", "1764", "1857", "1776"], "a": "1757"},
      {"q": "Who wrote 'Arthashastra'?", "options": ["Kautilya", "Chanakya", "Kalidasa", "Vishnu Sharma"], "a": "Kautilya"},
      {"q": "Indian National Congress founded in?", "options": ["1885", "1905", "1920", "1857"], "a": "1885"},
      {"q": "Who was the last Mughal emperor?", "options": ["Bahadur Shah II", "Aurangzeb", "Akbar", "Shah Jahan"], "a": "Bahadur Shah II"},
      {"q": "Which freedom movement was 1857?", "options": ["First War of Independence", "Non-cooperation", "Quit India", "Civil Disobedience"], "a": "First War of Independence"},
      {"q": "Who was Rani of Jhansi?", "options": ["Lakshmibai", "Ahilyabai", "Indira Gandhi", "Sarojini Naidu"], "a": "Lakshmibai"},
      {"q": "Who built Red Fort?", "options": ["Shah Jahan", "Akbar", "Aurangzeb", "Babur"], "a": "Shah Jahan"},
      {"q": "Partition of India happened in?", "options": ["1947", "1950", "1935", "1942"], "a": "1947"},
    ],
    "Geography": [
      {"q": "Largest continent?", "options": ["Asia", "Africa", "Europe", "America"], "a": "Asia"},
      {"q": "Longest river?", "options": ["Nile", "Amazon", "Ganga", "Yangtze"], "a": "Nile"},
      {"q": "Highest mountain?", "options": ["Everest", "K2", "Kangchenjunga", "Makalu"], "a": "Everest"},
      {"q": "Capital of Australia?", "options": ["Canberra", "Sydney", "Melbourne", "Perth"], "a": "Canberra"},
      {"q": "Largest desert?", "options": ["Sahara", "Gobi", "Kalahari", "Thar"], "a": "Sahara"},
      {"q": "Deepest ocean trench?", "options": ["Mariana Trench", "Tonga Trench", "Kuril Trench", "Java Trench"], "a": "Mariana Trench"},
      {"q": "Which is longest coastline?", "options": ["Canada", "India", "Australia", "USA"], "a": "Canada"},
      {"q": "Which is an island country?", "options": ["Japan", "China", "India", "Nepal"], "a": "Japan"},
      {"q": "Largest lake?", "options": ["Caspian Sea", "Superior", "Victoria", "Baikal"], "a": "Caspian Sea"},
      {"q": "Which country is called Land of Rising Sun?", "options": ["Japan", "China", "India", "Thailand"], "a": "Japan"},
    ],
    "English": [
      {"q": "Synonym of 'Happy'?", "options": ["Sad", "Joyful", "Angry", "Tired"], "a": "Joyful"},
      {"q": "Antonym of 'Strong'?", "options": ["Weak", "Powerful", "Tough", "Brave"], "a": "Weak"},
      {"q": "Plural of 'Child'?", "options": ["Childs", "Children", "Childes", "Child"], "a": "Children"},
      {"q": "Past tense of 'Go'?", "options": ["Went", "Gone", "Go", "Going"], "a": "Went"},
      {"q": "Opposite of 'Hot'?", "options": ["Cold", "Warm", "Boiling", "Cool"], "a": "Cold"},
      {"q": "Fill: She ___ happy.", "options": ["is", "am", "are", "be"], "a": "is"},
      {"q": "Choose article: I saw ___ cat.", "options": ["a", "an", "the", "none"], "a": "a"},
      {"q": "Synonym of 'Quick'?", "options": ["Fast", "Slow", "Lazy", "Late"], "a": "Fast"},
      {"q": "Antonym of 'Light'?", "options": ["Dark", "Bright", "Heavy", "Soft"], "a": "Dark"},
      {"q": "Plural of 'Mouse'?", "options": ["Mouses", "Mice", "Mouse", "Meese"], "a": "Mice"},
    ],
    "Economics": [
      {"q": "Microeconomics deals with?", "options": ["Individual", "Country", "World", "Company"], "a": "Individual"},
      {"q": "GDP measures?", "options": ["Economy size", "Population", "Area", "Exports"], "a": "Economy size"},
      {"q": "Demand curve slopes?", "options": ["Downward", "Upward", "Flat", "Vertical"], "a": "Downward"},
      {"q": "Inflation means?", "options": ["Price rise", "Price fall", "Money loss", "Savings"], "a": "Price rise"},
      {"q": "Money supply controlled by?", "options": ["Central Bank", "Govt", "Public", "Banks"], "a": "Central Bank"},
      {"q": "Capital is?", "options": ["Wealth", "Labor", "Land", "Production"], "a": "Wealth"},
      {"q": "Opportunity cost is?", "options": ["Next best alternative", "Profit", "Loss", "Investment"], "a": "Next best alternative"},
      {"q": "Which is direct tax?", "options": ["Income tax", "GST", "Customs", "Excise"], "a": "Income tax"},
      {"q": "Which is indirect tax?", "options": ["GST", "Income tax", "Property tax", "Wealth tax"], "a": "GST"},
      {"q": "Monopoly means?", "options": ["Single seller", "Many sellers", "No seller", "Few sellers"], "a": "Single seller"},
    ],
    "Sports": [
      {"q": "Which sport uses shuttlecock?", "options": ["Badminton", "Tennis", "Squash", "Table Tennis"], "a": "Badminton"},
      {"q": "FIFA is related to?", "options": ["Football", "Cricket", "Basketball", "Hockey"], "a": "Football"},
      {"q": "Olympics held every?", "options": ["4 years", "2 years", "3 years", "5 years"], "a": "4 years"},
      {"q": "Which sport uses puck?", "options": ["Ice Hockey", "Football", "Tennis", "Cricket"], "a": "Ice Hockey"},
      {"q": "Cricket field has?", "options": ["Pitch", "Court", "Ring", "Track"], "a": "Pitch"},
      {"q": "Tennis played in?", "options": ["Court", "Pitch", "Ring", "Field"], "a": "Court"},
      {"q": "Olympic gold medal given for?", "options": ["First place", "Second place", "Third place", "Participation"], "a": "First place"},
      {"q": "Who plays in goal in football?", "options": ["Goalkeeper", "Striker", "Defender", "Midfielder"], "a": "Goalkeeper"},
      {"q": "Basketball hoop height?", "options": ["10 ft", "12 ft", "8 ft", "9 ft"], "a": "10 ft"},
      {"q": "Longest tennis match?", "options": ["11 hours", "5 hours", "7 hours", "9 hours"], "a": "11 hours"},
    ],
    "Music": [
      {"q": "Piano has how many keys?", "options": ["88", "76", "61", "54"], "a": "88"},
      {"q": "Treble clef used for?", "options": ["High notes", "Low notes", "Drums", "Guitar"], "a": "High notes"},
      {"q": "Guitar has how many strings?", "options": ["6", "4", "5", "7"], "a": "6"},
      {"q": "Which is percussion instrument?", "options": ["Drums", "Violin", "Flute", "Piano"], "a": "Drums"},
      {"q": "Who is known as King of Pop?", "options": ["Michael Jackson", "Elvis", "Madonna", "Prince"], "a": "Michael Jackson"},
      {"q": "Solfège is?", "options": ["Musical notation", "Dance form", "Painting", "Drama"], "a": "Musical notation"},
      {"q": "Tempo indicates?", "options": ["Speed", "Pitch", "Volume", "Rhythm"], "a": "Speed"},
      {"q": "Forte means?", "options": ["Loud", "Soft", "Moderate", "Slow"], "a": "Loud"},
      {"q": "Piano means?", "options": ["Soft", "Loud", "Fast", "Slow"], "a": "Soft"},
      {"q": "Composer of 'Fur Elise'?", "options": ["Beethoven", "Mozart", "Bach", "Chopin"], "a": "Beethoven"},
    ],
    "Art": [
      {"q": "Mona Lisa painted by?", "options": ["Leonardo da Vinci", "Michelangelo", "Raphael", "Picasso"], "a": "Leonardo da Vinci"},
      {"q": "The Starry Night painted by?", "options": ["Van Gogh", "Monet", "Dali", "Rembrandt"], "a": "Van Gogh"},
      {"q": "Which is cubism artist?", "options": ["Picasso", "Van Gogh", "Michelangelo", "Da Vinci"], "a": "Picasso"},
      {"q": "Watercolor is?", "options": ["Painting technique", "Sculpture", "Music", "Dance"], "a": "Painting technique"},
      {"q": "Fresco is?", "options": ["Wall painting", "Canvas", "Digital", "Clay"], "a": "Wall painting"},
      {"q": "Sculpture made from?", "options": ["Stone", "Paper", "Ink", "Cloth"], "a": "Stone"},
      {"q": "Abstract art focuses on?", "options": ["Shapes & Colors", "Stories", "Music", "Dance"], "a": "Shapes & Colors"},
      {"q": "Famous Indian painter?", "options": ["Raja Ravi Varma", "Picasso", "Da Vinci", "Monet"], "a": "Raja Ravi Varma"},
      {"q": "Art museum stores?", "options": ["Paintings", "Books", "Music", "Films"], "a": "Paintings"},
      {"q": "Calligraphy is?", "options": ["Beautiful handwriting", "Sculpture", "Dance", "Music"], "a": "Beautiful handwriting"},
    ],
    "Technology": [
      {"q": "CPU stands for?", "options": ["Central Processing Unit", "Control Power Unit", "Computer Primary Unit", "Central Power Unit"], "a": "Central Processing Unit"},
      {"q": "HTTP stands for?", "options": ["HyperText Transfer Protocol", "HighText Transfer Protocol", "Hyper Transfer Text Protocol", "High Transfer Text Protocol"], "a": "HyperText Transfer Protocol"},
      {"q": "First computer invented by?", "options": ["Charles Babbage", "Alan Turing", "John von Neumann", "Bill Gates"], "a": "Charles Babbage"},
      {"q": "HTML used for?", "options": ["Web Pages", "Software", "Hardware", "OS"], "a": "Web Pages"},
      {"q": "RAM stands for?", "options": ["Random Access Memory", "Read Access Memory", "Run Access Memory", "Rapid Access Memory"], "a": "Random Access Memory"},
      {"q": "OS means?", "options": ["Operating System", "Open Source", "Operating Software", "Original System"], "a": "Operating System"},
      {"q": "Python is?", "options": ["Programming Language", "Operating System", "Web Browser", "Hardware Component"], "a": "Programming Language"},
    ],
  };

  void checkAnswer(String selectedAnswer) {
    String correctAnswer = quizData[widget.subject]![currentQ]["a"] as String;
    if (selectedAnswer == correctAnswer) {
      score++;
    }

    setState(() {
      if (currentQ < quizData[widget.subject]!.length - 1) {
        currentQ++;
      } else {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (_) => ResultPage(
                    score: score, totalQuestions: quizData[widget.subject]!.length, subject: widget.subject)));
      }
    });
  }

  void resetQuiz() {
    setState(() {
      currentQ = 0;
      score = 0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Quiz Reset! Start from Question 1.", style: TextStyle(color: lightColor)), backgroundColor: primaryColor),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (quizData[widget.subject] == null || quizData[widget.subject]!.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("Quiz - ${widget.subject}")),
        body: Center(child: Text("No questions available for this subject.", style: TextStyle(color: textColor))),
      );
    }

    var currentQuestion = quizData[widget.subject]![currentQ];
    String questionText = currentQuestion["q"] as String;
    List<String> options = currentQuestion["options"] as List<String>;

    return Scaffold(
      appBar: AppBar(
        title: Text("Quiz - ${widget.subject}"),
        backgroundColor: primaryColor,
      ),
      backgroundColor: backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Progress Indicator
            LinearProgressIndicator(
              value: (currentQ + 1) / quizData[widget.subject]!.length,
              backgroundColor: primaryColor.withOpacity(0.2), // Lighter primary color
              valueColor: AlwaysStoppedAnimation<Color>(accentColor),
            ),
            SizedBox(height: 20),
            // Question Number
            Text("Question ${currentQ + 1} of ${quizData[widget.subject]!.length}",
                style: TextStyle(fontSize: 16, color: primaryColor)),
            SizedBox(height: 10),
            // Question Text
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: lightColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300, // Lighter shadow
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Text(questionText,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: textColor)),
            ),
            SizedBox(height: 25),
            // Options
            ...options.map((option) => Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: ElevatedButton(
                onPressed: () => checkAnswer(option),
                style: Theme.of(context).elevatedButtonTheme.style!.copyWith(
                  minimumSize: MaterialStateProperty.all(Size(double.infinity, 50)),
                ),
                child: Text(option),
              ),
            )).toList(),
          ],
        ),
      ),
      // Floating Action Button to Reset Quiz
      floatingActionButton: FloatingActionButton(
        onPressed: resetQuiz,
        backgroundColor: accentColor,
        child: Icon(Icons.refresh, color: lightColor),
        tooltip: 'Reset Quiz',
      ),
      // Bottom Navigation Bar for Quiz Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        backgroundColor: primaryColor,
        selectedItemColor: accentColor,
        unselectedItemColor: primaryColor.withOpacity(0.5), // Lighter primary for unselected
        onTap: (index) {
          if (index == 1) {
            Navigator.pop(context);
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.question_answer),
            label: "Current Quiz",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.arrow_back),
            label: "Back to Subjects",
          ),
        ],
      ),
    );
  }
}

// ---------------- RESULT PAGE (Updated Colors) ----------------
class ResultPage extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final String subject;

  ResultPage({required this.score, required this.totalQuestions, required this.subject});

  @override
  Widget build(BuildContext context) {
    double percentage = (score / totalQuestions) * 100;
    String resultText = percentage >= 70 ? "Excellent! 🏆" : (percentage >= 50 ? "Good Job! 👍" : "Keep Practicing. 📚");

    return Scaffold(
      appBar: AppBar(
        title: Text("Quiz Results"),
        backgroundColor: primaryColor,
        automaticallyImplyLeading: false,
      ),
      backgroundColor: backgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.emoji_events, size: 80, color: accentColor),
              SizedBox(height: 20),
              Text(
                "Results for $subject",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor),
              ),
              SizedBox(height: 10),
              Text(
                resultText,
                style: TextStyle(fontSize: 20, color: primaryColor),
              ),
              SizedBox(height: 30),
              Text(
                "You scored $score out of $totalQuestions",
                style: TextStyle(fontSize: 22, color: textColor),
              ),
              SizedBox(height: 10),
              Text(
                "Percentage: ${percentage.toStringAsFixed(1)}%",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryColor),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  final quizApp = context.findAncestorWidgetOfExactType<QuizApp>();
                  if (quizApp != null) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => HomePage(currentUser: quizApp.currentUser)),
                    );
                  } else {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  }
                },
                style: Theme.of(context).elevatedButtonTheme.style,
                child: Text("Go to Home"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}