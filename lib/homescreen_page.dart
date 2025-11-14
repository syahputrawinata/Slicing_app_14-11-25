import 'package:app_141125/donate_page.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          "Search Filter",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: "Option 1"),
            Tab(text: "Option 2"),
            Tab(text: "Option 3"),
          ],
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorWeight: 3,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTabContent(context, 1),
          _buildTabContent(context, 2),
          _buildTabContent(context, 3),
        ],
      ),
    );
  }

  Widget _buildTabContent(BuildContext context, int tabIndex) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: ListView(
        padding: EdgeInsets.all(20),
        children: [
          ..._buildItems(context, tabIndex),
        ],
      ),
    );
  }

  List<Widget> _buildItems(BuildContext context, int tabIndex) {
    final items = [
      {
        "title": "Help Lorem ipsum 01",
        "description":
            "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod"
      },
      {
        "title": "Help Lorem ipsum 02",
        "description":
            "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod"
      },
      {
        "title": "Help Lorem ipsum 03",
        "description":
            "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod"
      },
      {
        "title": "Help Lorem ipsum 04",
        "description":
            "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod"
      },
    ];

    return items
        .map((item) =>
            _buildSearchItem(context, item["title"]!, item["description"]!))
        .toList();
  }

  Widget _buildSearchItem(
      BuildContext context, String title, String description) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DonatePage()),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 6,
              offset: Offset(0, 3),
            )
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.camera_alt, color: Colors.teal, size: 28),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black),
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
