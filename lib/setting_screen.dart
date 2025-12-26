import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/const.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool isDarkMode = true;
  static const Color kPrimaryColor = Color(0xFF0084FF);
  static const Color kBackgroundColor = Color(0xFF202020);
  static const Gradient kPremiumContainer = LinearGradient(
    colors: [Color(0xFF0084FF), Color(0xFF00C6FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const Color kCardColor = Color(0xFF2C2C2C);
  static const Color kTextColor = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Settings",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: kTextColor,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(CupertinoIcons.back, color: kTextColor),
          onPressed: () {},
        ),
      ),
      body: ListView(
        children: [
          SizedBox(height: 20),
          Center(
            child: Stack(
              children: [
                Container(
                  clipBehavior: Clip.antiAlias,
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  child: Image.network(MyLink.imgLink),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: kPrimaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.edit, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Dimuthu Wayaman",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 5),
              Icon(Icons.edit, color: kTextColor, size: 18),
            ],
          ),
          Center(
            child: Text(
              "example@gmail.com",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ),
          SizedBox(height: 10),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              gradient: kPremiumContainer,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.workspace_premium,
                            size: 50,
                            color: Colors.amber,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Go Premium",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Get unlimited access to all features and remove ads",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Text(
                  "General",
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(child: Divider(color: Colors.grey, thickness: 1)),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: kCardColor,
              borderRadius: BorderRadius.circular(15),
            ),
            margin: EdgeInsetsDirectional.symmetric(
              horizontal: 20,
              vertical: 5,
            ),
            padding: EdgeInsetsDirectional.symmetric(vertical: 10),
            child: Column(
              children: [
                CupertinoListTile(
                  title: Text(
                    "Security",
                    style: TextStyle(color: kTextColor, fontSize: 16),
                  ),
                  leading: Icon(CupertinoIcons.lock_shield, color: kTextColor),
                  trailing: Icon(
                    CupertinoIcons.forward,
                    color: kTextColor,
                    size: 16,
                  ),
                  onTap: () {},
                ),
                Divider(color: Colors.grey.shade800, height: 1),
                CupertinoListTile(
                  title: Text(
                    "Language",
                    style: TextStyle(color: kTextColor, fontSize: 16),
                  ),
                  leading: Icon(CupertinoIcons.globe, color: kTextColor),
                  trailing: Row(
                    children: [
                      Text(
                        "English",
                        style: TextStyle(color: kTextColor, fontSize: 14),
                      ),
                      SizedBox(width: 5),
                      Icon(CupertinoIcons.forward, color: kTextColor, size: 16),
                    ],
                  ),
                  onTap: () {},
                ),
                Divider(color: Colors.grey.shade800, height: 1),
                CupertinoListTile(
                  title: Text(
                    "Theme",
                    style: TextStyle(color: kTextColor, fontSize: 16),
                  ),
                  leading: Icon(CupertinoIcons.brightness, color: kTextColor),
                  trailing: CupertinoSwitch(
                    value: isDarkMode,
                    onChanged: (bool value) {
                      setState(() {
                        isDarkMode = value;
                      });
                    },
                    activeColor: kPrimaryColor,
                  ),
                  onTap: () {
                    setState(() {
                      isDarkMode = !isDarkMode;
                    });
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Text(
                  "About",
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(child: Divider(color: Colors.grey, thickness: 1)),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: kCardColor,
              borderRadius: BorderRadius.circular(15),
            ),
            margin: EdgeInsetsDirectional.symmetric(
              horizontal: 20,
              vertical: 5,
            ),
            padding: EdgeInsetsDirectional.symmetric(vertical: 10),
            child: Column(
              children: [
                CupertinoListTile(
                  title: Text(
                    "Privacy Policy",
                    style: TextStyle(color: kTextColor, fontSize: 16),
                  ),
                  leading: Icon(CupertinoIcons.lock_fill, color: kTextColor),
                  trailing: Icon(
                    CupertinoIcons.forward,
                    color: kTextColor,
                    size: 16,
                  ),
                  onTap: () {},
                ),
                Divider(color: Colors.grey.shade800, height: 1),
                CupertinoListTile(
                  title: Text(
                    "About this app",
                    style: TextStyle(color: kTextColor, fontSize: 16),
                  ),
                  leading: Icon(CupertinoIcons.globe, color: kTextColor),
                  trailing: Icon(
                    CupertinoIcons.forward,
                    color: kTextColor,
                    size: 16,
                  ),
                  onTap: () {},
                ),
                Divider(color: Colors.grey.shade800, height: 1),
                CupertinoListTile(
                  title: Text(
                    "Logout",
                    style: TextStyle(color: Colors.redAccent, fontSize: 16),
                  ),
                  leading: Icon(CupertinoIcons.power, color: Colors.redAccent),

                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
