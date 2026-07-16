import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

void main() => runApp(HarzEcosystemApp());

class HarzEcosystemApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Harz Ecosystem',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Color(0xFF06080F),
        brightness: Brightness.dark,
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;
  Map<String, dynamic> _mcStats = {};
  Map<String, dynamic> _csStats = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    try {
      final mcRes = await http.post(
        Uri.parse('https://superagent-2286fb2f.base44.app/functions/mindCareAI'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'action': 'stats'}),
      );
      final csRes = await http.post(
        Uri.parse('https://superagent-2286fb2f.base44.app/functions/cyberShieldX'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'action': 'stats'}),
      );
      setState(() {
        _mcStats = jsonDecode(mcRes.body)['stats'] ?? {};
        _csStats = jsonDecode(csRes.body)['stats'] ?? {};
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🌐 Harz Ecosystem', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(icon: Icon(Icons.refresh), onPressed: _loadStats)],
      ),
      body: _loading ? Center(child: CircularProgressIndicator()) : _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.psychology), label: 'MindCare'),
          BottomNavigationBarItem(icon: Icon(Icons.security), label: 'CyberShield'),
          BottomNavigationBarItem(icon: Icon(Icons.health_and_safety), label: 'Health'),
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Platforms'),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_index) {
      case 0: return _dashboard();
      case 1: return _mindcare();
      case 2: return _cyberShield();
      case 3: return _health();
      case 4: return _platforms();
      default: return _dashboard();
    }
  }

  Widget _dashboard() {
    return ListView(padding: EdgeInsets.all(16), children: [
      _statCard('Platforms', '20', 'Live & deployed', Colors.deepPurple),
      _statCard('AI Agents', '62+', 'Across all platforms', Colors.cyan),
      _statCard('GitHub Repos', '39', 'With CI/CD', Colors.green),
      _statCard('Vercel Sites', '24', 'Production', Colors.amber),
      _statCard('Agent Success', '95.8%', 'Avg across fleet', Colors.teal),
      _statCard('Daily Automations', '14', 'Running 24/7', Colors.pink),
    ]);
  }

  Widget _mindcare() {
    final s = _mcStats;
    return ListView(padding: EdgeInsets.all(16), children: [
      Card(child: ListTile(
        title: Text('🧠 MindCare AI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        subtitle: Text('Personalized Mental Health Platform'),
      )),
      _statCard('AI Agents', '${s['ai_agents'] ?? 7}', 'Council members', Colors.deepPurple),
      _statCard('Active Agents', '${s['active_agents'] ?? 7}', 'Online now', Colors.cyan),
      _statCard('Success Rate', '${s['avg_agent_success'] ?? 95.9}%', 'Avg across agents', Colors.green),
      Card(child: ListTile(
        leading: Icon(Icons.chat, color: Colors.deepPurple),
        title: Text('AI Chat'),
        subtitle: Text('Talk to your mental health companion'),
        onTap: () => _showChat(context, 'mindcare'),
      )),
      Card(child: ListTile(
        leading: Icon(Icons.mood, color: Colors.amber),
        title: Text('Mood Tracking'),
        subtitle: Text('8-emotion daily tracker'),
      )),
      Card(child: ListTile(
        leading: Icon(Icons.assignment, color: Colors.cyan),
        title: Text('Assessments'),
        subtitle: Text('PHQ-9, GAD-7, WHO-5, PSS'),
      )),
      Card(child: ListTile(
        leading: Icon(Icons.self_improvement, color: Colors.teal),
        title: Text('Therapy Exercises'),
        subtitle: Text('CBT, DBT, ACT, Mindfulness'),
      )),
      Card(child: ListTile(
        leading: Icon(Icons.warning, color: Colors.red),
        title: Text('Crisis Resources'),
        subtitle: Text('Emergency hotlines & support'),
        onTap: () => _showCrisis(context),
      )),
    ]);
  }

  Widget _cyberShield() {
    final s = _csStats;
    return ListView(padding: EdgeInsets.all(16), children: [
      Card(child: ListTile(
        title: Text('🛡️ CYBER SHIELD X', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        subtitle: Text('Autonomous AI Cyber Defense'),
      )),
      _statCard('AI Agents', '${s['ai_agents'] ?? 37}', '14 exec + 23 specialist', Colors.cyan),
      _statCard('Active', '${s['active_agents'] ?? 33}', 'Monitoring now', Colors.green),
      _statCard('Threats Detected', '${s['threats_detected'] ?? 0}', '${s['threats_blocked'] ?? 0} blocked', Colors.red),
      _statCard('Open Incidents', '${s['open_incidents'] ?? 0}', '${s['total_incidents'] ?? 0} total', Colors.amber),
      _statCard('Vulnerabilities', '${s['vulnerabilities'] ?? 0}', '${s['patched_vulns'] ?? 0} patched', Colors.orange),
      _statCard('Success Rate', '${s['avg_agent_success'] ?? 95.8}%', 'Avg across fleet', Colors.teal),
      Card(child: ListTile(
        leading: Icon(Icons.bug_report, color: Colors.red),
        title: Text('Simulate Attack'),
        subtitle: Text('Test detection engine'),
        onTap: () => _simulateAttack(context),
      )),
      Card(child: ListTile(
        leading: Icon(Icons.security, color: Colors.green),
        title: Text('Security Score'),
        subtitle: Text('Current health score'),
        onTap: () => _showScore(context),
      )),
      Card(child: ListTile(
        leading: Icon(Icons.verified_user, color: Colors.cyan),
        title: Text('Compliance'),
        subtitle: Text('ISO27001, SOC2, PCI-DSS, GDPR, HIPAA, NIST'),
      )),
    ]);
  }

  Widget _health() {
    return ListView(padding: EdgeInsets.all(16), children: [
      Card(child: ListTile(
        title: Text('🏥 OMEGA HEALTH AI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        subtitle: Text('AI-Powered Health Platform'),
      )),
      _statCard('AI Agents', '18', 'Medical specialists', Colors.teal),
      _statCard('Entities', '12', 'Health data models', Colors.cyan),
      Card(child: ListTile(
        leading: Icon(Icons.medical_services, color: Colors.red),
        title: Text('Symptom Checker'),
        subtitle: Text('AI-powered symptom assessment'),
      )),
      Card(child: ListTile(
        leading: Icon(Icons.fitness_center, color: Colors.green),
        title: Text('Fitness Plans'),
        subtitle: Text('Personalized workout plans'),
      )),
      Card(child: ListTile(
        leading: Icon(Icons.restaurant, color: Colors.amber),
        title: Text('Nutrition Plans'),
        subtitle: Text('AI meal planning'),
      )),
      Card(child: ListTile(
        leading: Icon(Icons.medication, color: Colors.purple),
        title: Text('Medications'),
        subtitle: Text('Track & manage prescriptions'),
      )),
    ]);
  }

  Widget _platforms() {
    final platforms = [
      ['HarzDM', 'Marketplace', 'https://harzdm-marketplace.vercel.app'],
      ['BuildBot AI', 'Construction', ''],
      ['Omega Infinity', 'Enterprise', ''],
      ['TradeOS', 'Trading', 'https://tradeos.vercel.app'],
      ['Omega Content AI', 'Content Studio', 'https://omega-content-ai.vercel.app'],
      ['Estate City AI', 'Real Estate', 'https://abuja-estate-city-ai.vercel.app'],
      ['ContentPilot', 'Content SaaS', ''],
      ['Nexal Media', 'Ad Platform', ''],
      ['Apex Bank', 'Digital Bank', ''],
      ['HostMaster', 'Domain/Hosting', ''],
      ['Oracle AI', 'Astrology', ''],
      ['HarzAjo', 'Savings Groups', 'https://harzajo.vercel.app'],
      ['HarzPay', 'Bill Payments', 'https://harzpay.vercel.app'],
      ['HarzFX', 'Currency Exchange', 'https://harzfx.vercel.app'],
      ['HarzLend', 'Micro-Loans', 'https://harzlend.vercel.app'],
      ['Omega Health', 'Healthcare', 'https://omega-health-ai.vercel.app'],
      ['MindCare AI', 'Mental Health', 'https://mindcare-ai.vercel.app'],
      ['Cyber Shield X', 'Cybersecurity', 'https://cyber-shield-x.vercel.app'],
    ];
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: platforms.length,
      itemBuilder: (ctx, i) => Card(
        child: ListTile(
          leading: CircleAvatar(child: Text(platforms[i][0][0])),
          title: Text(platforms[i][0]),
          subtitle: Text(platforms[i][1]),
          trailing: Icon(Icons.open_in_new, size: 18, color: Colors.cyan),
        ),
      ),
    );
  }

  Widget _statCard(String title, String value, String label, Color color) {
    return Card(margin: EdgeInsets.only(bottom: 8), child: Padding(
      padding: EdgeInsets.all(16),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: TextStyle(fontSize: 12, color: Colors.grey)),
          Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
        ]),
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
      ]),
    ));
  }

  void _showChat(BuildContext context, String type) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(type: type)));
  }

  void _showCrisis(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text('🚨 Crisis Resources'),
      content: Text('Nigeria:\n• Suicide Prevention: 0800-200-400\n• Emergency: 112 or 199\n• Nearest hospital\n\nInternational:\n• IASP: iasp.info\n• Befrienders: befrienders.org\n• Samaritans: 116 123'),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Close'))],
    ));
  }

  void _simulateAttack(BuildContext context) async {
    final types = ['malware', 'ransomware', 'phishing', 'ddos', 'sql_injection', 'rce'];
    final type = types[DateTime.now().millisecond % types.length];
    try {
      final res = await http.post(
        Uri.parse('https://superagent-2286fb2f.base44.app/functions/cyberShieldX'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'action': 'simulate_attack', 'attack_type': type}),
      );
      final d = jsonDecode(res.body);
      showDialog(context: context, builder: (_) => AlertDialog(
        title: Text('⚡ $type Attack Simulated'),
        content: Text('Severity: ${d['threat']['severity']}\nRisk Score: ${d['threat']['risk_score']}/100\n\nAI: ${d['threat']['ai_analysis']}'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))],
      ));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed: $e')));
    }
  }

  void _showScore(BuildContext context) async {
    try {
      final res = await http.post(
        Uri.parse('https://superagent-2286fb2f.base44.app/functions/cyberShieldX'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'action': 'security_score'}),
      );
      final d = jsonDecode(res.body);
      showDialog(context: context, builder: (_) => AlertDialog(
        title: Text('📈 Security Score: ${d['score']}/100 (Grade: ${d['grade']})'),
        content: Text('Open incidents: ${d['breakdown']['open_incidents']}\nCritical threats: ${d['breakdown']['critical_threats']}\nHigh vulns: ${d['breakdown']['high_vulns']}'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))],
      ));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed: $e')));
    }
  }
}

class ChatScreen extends StatefulWidget {
  final String type;
  ChatScreen({required this.type});
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  List<Map<String, String>> _messages = [];

  Future<void> _send() async {
    final msg = _controller.text.trim();
    if (msg.isEmpty) return;
    setState(() {
      _messages.add({'role': 'user', 'text': msg});
      _controller.clear();
    });
    try {
      final res = await http.post(
        Uri.parse('https://superagent-2286fb2f.base44.app/functions/mindCareAI'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'action': 'chat', 'message': msg}),
      );
      final d = jsonDecode(res.body);
      setState(() {
        _messages.add({'role': 'ai', 'text': d['response'] ?? 'No response'});
      });
    } catch (e) {
      setState(() {
        _messages.add({'role': 'ai', 'text': 'Connection error'});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('🧠 MindCare Chat')),
      body: Column(children: [
        Expanded(child: ListView.builder(
          itemCount: _messages.length,
          itemBuilder: (ctx, i) {
            final m = _messages[i];
            return Align(
              alignment: m['role'] == 'user' ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(margin: EdgeInsets.all(8), padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: m['role'] == 'user' ? Colors.deepPurple : Colors.blueGrey[800],
                  borderRadius: BorderRadius.circular(12)),
                child: Text(m['text']!, style: TextStyle(fontSize: 14)),
              ),
            );
          },
        )),
        Padding(padding: EdgeInsets.all(8), child: Row(children: [
          Expanded(child: TextField(controller: _controller, decoration: InputDecoration(hintText: 'How are you feeling?')),
          IconButton(icon: Icon(Icons.send), onPressed: _send),
        ])),
      ]),
    );
  }
}
