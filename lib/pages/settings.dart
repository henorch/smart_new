import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smartnews/provider/ThemeProvider.dart';


class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<Themeprovider>(context);
    double slidervalue = 18.0;

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Dark Mode",
                  style: TextStyle(fontSize: 18),
                ),
            
                // The switch connects directly to the provider
                Switch(
                  value: themeProvider.isDark,
                  onChanged: (value) {
                    themeProvider.setTheme(); 
                  },
                )
            
                
              ],
            ),

            Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Font size",
              style: TextStyle(fontSize: 18),
            ),

           Slider(
            min: 10,
            max: 20,
            value: slidervalue, 
            divisions: 4,
            onChanged: (double value){
              setState(() {
                slidervalue = value;
              });
           })

            
          ],
        ),

        InkWell(
          child: Text("About app"),
          onTap: (){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("snackbar"),),);
          },
        )
          ],
        ),
      
      ),
    );
  }
}
