
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:wave_app/models/menu.dart';
import 'package:wave_app/models/transaction.dart';
import 'package:wave_app/utils/image_constant.dart';
import 'package:wave_app/widgets/menu_widget.dart';
import 'package:wave_app/screens/settings_screen.dart';

class homeScreen extends StatefulWidget {
  const homeScreen({super.key});

  @override
  State<homeScreen> createState() => _homeScreenState();
}

class _homeScreenState extends State<homeScreen> {

  bool isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 90,
            pinned: true,
            backgroundColor: Theme.of(context).primaryColor,
            leading: IconButton(
                onPressed: (){
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => SettingsScreen()),
                  );
                },
                icon: Icon(
                  Icons.settings,
                  color: Colors.white,
                ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: GestureDetector(
                onTap: (){
                  setState(() {
                    isVisible = !isVisible;
                  });
                },
                child:  Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(text: TextSpan(text:
                    isVisible ? "500.000" : "•••••••••••",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold
                        ),
                        children: [
                          TextSpan(text:
                          isVisible ? "F" : ""  ,
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold
                            ),
                          )
                        ]
                    ),
                    ),
                    SizedBox(
                      width: 7,
                    ),
                    Icon(
                      !isVisible ? Icons.visibility : Icons.visibility_off,
                      color: Colors.white,
                      size: 26,
                    ),
                  ],
                ),
              ),
            ),

          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(
                  height: 200,
                  child: Stack(
                    children: [
                      Container(
                        color: Theme.of(context).primaryColor,
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(

                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20)),
                          ),
                          height: 60,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(
                            vertical: 16,horizontal: 50),
                        decoration: BoxDecoration(
                            color: Colors.blue,
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                              image: AssetImage("assets/images/wave.png"),
                            fit: BoxFit.cover,
                            colorFilter: ColorFilter.mode(
                                Colors.blue.shade700,
                                BlendMode.srcOut,
                            ),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15)
                                ),
                                width: 160,
                                height: 160,
                                child: Column(
                                  children: [
                                    Container(
                                        width:130,
                                        height:130,
                                        margin: EdgeInsets.only(top: 6),
                                        child: PrettyQrView.data(
                                          data: 'lorem ipsum dolor sit amet',

                                        )
                                    ),
                                    SizedBox(height: 4),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.camera_alt,
                                        size: 20,
                                        ),
                                        Text("Scanner"),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Align(
                                alignment: Alignment.bottomRight,
                                child: Image.asset(
                                    ImageConstant.imgBg,width: 60
                                ),
                            ),
                          ],
                        ),
                      ),

                    ],

                  ),
                ),
                GridView.builder(
                  physics: ClampingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4
                  ),
                  shrinkWrap: true,
                  itemCount: Menu.menuList.length,
                  itemBuilder: (context , index){
                    Menu m = Menu.menuList[index];
                    return MenuWidget(
                      icon: m.icon,
                      title: m.title,
                      color: m.color,
                    );
                  },

                ),
                Divider(
                  thickness: 2,
                  color: Colors.grey.withValues(alpha: .2),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: Transaction.TransactionList.length>10?10:Transaction.TransactionList.length,
                  padding: EdgeInsets.zero,
                  physics: ClampingScrollPhysics(),
                  itemBuilder: (context,index){
                    Transaction t = Transaction.TransactionList[index];
                    bool isPlus = t.type == Ttype.depot || t.type == Ttype.reception;
                    return Container(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${t.type==Ttype.reception ? 'De ' : t.type==Ttype.envoi ? 'A ' : ''}${t.title}',
                                style: GoogleFonts.dmSans(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),),
                              Text(
                                '${isPlus? '' : '-'}''${t.amount}F',
                                style: GoogleFonts.dmSans(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),),
                            ],
                          ),
                          SizedBox(height: 5,),
                          Text(t.date.toIso8601String(),style: GoogleFonts.dmSans(
                            color: Colors.grey,

                          ),)
                        ],
                      ),
                    );
                  }
                ),
              ],
            )
          )
        ],
      ),

    );
  }

  }

