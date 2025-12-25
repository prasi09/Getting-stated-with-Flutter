import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

main(){
  runApp(MyApplication());
}

class MyApplication extends StatelessWidget{
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
        theme: ThemeData(primaryColor: Colors.blue),
        darkTheme: ThemeData(primaryColor: Colors.grey),
        color: Colors.amberAccent,
        debugShowCheckedModeBanner: false,
        home:const HomeActivity(),

    );//materialapp
  }

}

class HomeActivity extends StatelessWidget{
  const HomeActivity({super.key});

  myMessage(message,context){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message))
    );
  }

  @override
  Widget build(BuildContext context) {
    ButtonStyle buttonStyle= ElevatedButton.styleFrom(
      padding: EdgeInsets.all(10),
      backgroundColor: Colors.red,
      foregroundColor: Colors.lightGreenAccent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(150))
      )
    );
    return Scaffold(
      appBar: AppBar(
        title: Text("myApplication"),
        backgroundColor: Colors.blueGrey,
        titleSpacing: 5,
        toolbarHeight: 60,
        toolbarOpacity: 1,
        elevation: 0,
        actions: [
          IconButton(onPressed: (){myMessage("This is the Home Icon", context);}, icon: Icon(Icons.account_balance)),
          IconButton(onPressed: (){myMessage("Whats up?", context);}, icon: Icon(Icons.accessibility_sharp)),
          IconButton(onPressed: (){myMessage("Have a great day", context);}, icon: Icon(Icons.ac_unit_outlined)),
          IconButton(onPressed: (){myMessage("See you tommorow!!", context);}, icon: Icon(Icons.accessible_forward_rounded)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 15,
        child: Icon(Icons.add_circle),
        backgroundColor: Colors.redAccent,
        onPressed: (){
          myMessage("This is the floating action button", context);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add_box),label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications),label: "Notification"),
        ],
        onTap: (int index){
          if(index==0){
            myMessage("The Home Page", context);
          }
          if(index==1){
            myMessage("The Add to Cart Page", context);
          }
          if(index==2){
            myMessage("Your Notification", context);
          }
        },
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.all(0),
                child: UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.blueGrey,
                  ),
                  accountName: Text("Prasiddha Shiwakoti",style: TextStyle(color: Colors.black)),
                  accountEmail: Text("prasiddha.shiwakoti@gmail.com",style: TextStyle(color: Colors.black)),
                  currentAccountPicture: Image.network("https://img.freepik.com/premium-photo/closeup-shot-person-with-beard-perfect-various-projects_153912-152992.jpg"),
                  currentAccountPictureSize: Size.square(55),
                  onDetailsPressed: (){myMessage("Here are my profile Details!", context);},
                )
            ),

            ListTile(
                leading:Icon(Icons.home),
                title:Text('Home'),
                onTap: (){myMessage("Home Page", context);}
            ),
            ListTile(
                leading:Icon(Icons.add_alarm_outlined),
                title:Text('Your Order'),
                onTap: (){myMessage("Your Order is blablabla", context);}
            ),
            ListTile(
                leading:Icon(Icons.add_home_sharp),
                title:Text('Your Address'),
                onTap: (){myMessage("Address", context);}
            ),
            ListTile(
                leading:Icon(Icons.help),
                title:Text('Help'),
                onTap: (){myMessage("Help", context);}
            ),
            ListTile(leading:Icon(Icons.contact_mail),
                title:Text('Contact Us'),
                onTap: (){myMessage("You can contact us via mail", context);}
            ),
          ],
        ),
      ),
      //end drawer iss similar to that of the drawer its just that the hamburger menu doesnt
      // appear for the end drawer so we need to slide from the right side of the screen to
      // view the end drawer
      //just add endDrawer: Drawer(......) all same

      // body: Container(
      //   height: 300,
      //   width: 250,
      //   alignment: Alignment.center,
      //   margin: EdgeInsets.all(60),
      //   padding: EdgeInsets.all(15),//fromLTRB(1,1,1,1),
      //   decoration: BoxDecoration(
      //     color: Colors.blueAccent,
      //     border: Border.all(
      //       color:Colors.lightGreenAccent,
      //       width:8,
      //     ),
      //   ),
      //   child: Image.network("https://img.freepik.com/premium-photo/closeup-shot-person-with-beard-perfect-various-projects_153912-152992.jpg"),
      // ),

      // body: Row(
      //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //
      //   children: [
      //     Container(
      //       height: 150,
      //       width: 100,
      //       child: Image.network("https://img.freepik.com/premium-photo/closeup-shot-person-with-beard-perfect-various-projects_153912-152992.jpg"),
      //     ),
      //     Container(
      //       height: 150,
      //       width: 100,
      //       child: Image.network("https://img.freepik.com/premium-photo/closeup-shot-person-with-beard-perfect-various-projects_153912-152992.jpg"),
      //     ),
      //     Container(
      //       height: 150,
      //       width: 100,
      //       child: Image.network("https://img.freepik.com/premium-photo/closeup-shot-person-with-beard-perfect-various-projects_153912-152992.jpg"),
      //     )
      //   ],
      // ),

      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextButton(
              onPressed: (){myMessage("This is my text Button in Flutter", context);},
              child: Text("Text Button")
          ),
          ElevatedButton(
              onPressed: (){myMessage("This is my Elevated Button in Flutter", context);},
              child: Text("Elevated Button"),
            style: buttonStyle,
          ),
          OutlinedButton(onPressed: (){myMessage("This is my Outlined Button in Flutter", context);},
              child: Text("Outlined Button")
          )
        ],
      ),
    );
  }

}