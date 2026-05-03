import 'package:flutter/material.dart';
import 'etudiant.dart';

class Home extends StatefulWidget {
final String username;
const Home({super.key, required this.username});

@override
State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
int _currentIndex = 0;

void changeTab(int index) {
setState(() {
_currentIndex = index;
});
}

@override
Widget build(BuildContext context) {
final pages = [
_HomeContent(username: widget.username, onNavigate: changeTab),
EtudiantPage(),
const _MessagesPage(),
const _PlanningPage(),
];

return Scaffold(
backgroundColor: const Color(0xFFF8F9FA),
appBar: AppBar(
backgroundColor: Colors.white,
elevation: 0,
title: const Text(
'Ma classe SIL2',
style: TextStyle(
fontWeight: FontWeight.bold,
color: Color(0xFF1A1A2E),
),
),
),
body: pages[_currentIndex],
bottomNavigationBar: BottomNavigationBar(
currentIndex: _currentIndex,
onTap: changeTab,
type: BottomNavigationBarType.fixed,
selectedItemColor: const Color(0xFF1A73E8),
unselectedItemColor: Colors.grey,
items: const [
BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Etudiant'),
BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Messages'),
BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Planning'),
],
),
);
}
}

// ── Widget HomeContent ──────────────────────────────────────────────
class _HomeContent extends StatelessWidget {
final String username;
final void Function(int) onNavigate;

const _HomeContent({required this.username, required this.onNavigate});

@override
Widget build(BuildContext context) {
return Center(
child: Text(
'Bienvenue, $username !',
style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
),
);
}
}

// ── Widget MessagesPage ─────────────────────────────────────────────
class _MessagesPage extends StatelessWidget {
const _MessagesPage();

@override
Widget build(BuildContext context) {
return const Center(child: Text('Messages'));
}
}

// ── Widget PlanningPage ─────────────────────────────────────────────
class _PlanningPage extends StatelessWidget {
const _PlanningPage();

@override
Widget build(BuildContext context) {
return const Center(child: Text('Planning'));
}
}
