import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:mynewapp/Model/Currency.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import 'package:intl/intl.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'yagot',
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            fontFamily: 'yagot',
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
          headlineMedium: TextStyle(
            fontFamily: 'yagot',
            fontWeight: FontWeight.w300,
            fontSize: 14,
            color: Colors.white,
          ),
          bodyMedium: TextStyle(
            fontFamily: 'yagot',
            fontWeight: FontWeight.w300,
            fontSize: 13,
          ),
          displayLarge: TextStyle(
            fontFamily: 'yagot',
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Colors.green,
          ),
          displaySmall: TextStyle(
            fontFamily: 'yagot',
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Colors.red,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('fa'), // farsi
      ],

      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Currency> currency = [];

  Future getResponse(BuildContext context) async {
    var url =
        "https://sasansafari.com/flutter/api.php?access_key=flutter123456";

    var value = await http.get(Uri.parse(url));
    if (currency.isEmpty) {
      if (value.statusCode == 200) {
        showSnackBar(context, "به روز رسانی با موفقیت انجام شد");
        List jsonList = convert.jsonDecode(value.body);
        if (jsonList.isNotEmpty) {
          for (int i = 0; i < jsonList.length; i++) {
            setState(() {
              currency.add(
                Currency(
                  id: jsonList[i]["id"],
                  tittle: jsonList[i]["title"],
                  price: jsonList[i]["price"],
                  changes: jsonList[i]["changes"],
                  status: jsonList[i]["status"],
                ),
              );
            });
          }
        }
      }
    }
    return value;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getResponse(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 243, 243, 243),
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset("assets/images/icon.png"),
            SizedBox(width: 8),
            Text("قیمت به روز ارز", style: TextTheme.of(context).headlineLarge),

            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,

                child: Image.asset("assets/images/menu.png"),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset("assets/images/menu.png"),
                  SizedBox(width: 8),
                  Text(
                    " نرح ارز آزاد چقدر است؟ ",
                    style: TextTheme.of(context).headlineLarge,
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                "بورس تهران هفته دوم شهریور را قرمزپوش آغاز کرد؛ شاخص کل با سقوط ۳۵ هزار واحدی دوباره به زیر کانال ۲.۴ میلیون رفت. ",
                style: TextTheme.of(context).bodyMedium,

                //textDirection: TextDirection.rtl,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 24.0),
                child: Container(
                  width: double.infinity,
                  height: 35,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Color.fromARGB(255, 130, 130, 130),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "نام آزاد ارز",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      Text(
                        "قیمت",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      Text(
                        "تغییر",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: MediaQuery.sizeOf(context).height / 2,
                child: listFutureBuilder(context),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  width: double.infinity,
                  height: MediaQuery.sizeOf(context).height / 16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1000),
                    color: Color.fromARGB(255, 232, 232, 232),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height / 16,
                        child: TextButton.icon(
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(
                              Color.fromARGB(255, 202, 193, 255),
                            ),
                          ),
                          onPressed: () {
                            currency.clear();
                            listFutureBuilder(context);
                          },
                          icon: Icon(
                            CupertinoIcons.refresh_bold,
                            color: Colors.black,
                          ),
                          label: Text(
                            'به روزرسانی',
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                        ),
                      ),
                      Text(
                        " آخرین به روزرسانی ${getTime()}",
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      SizedBox(width: 8),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  FutureBuilder<dynamic> listFutureBuilder(BuildContext context) {
    return FutureBuilder(
      builder: (context, snapshot) {
        return snapshot.hasData
            ? ListView.separated(
                physics: BouncingScrollPhysics(),
                itemCount: currency.length,
                itemBuilder: (BuildContext context, int position) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: MyItems(position, currency),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  if ((index + 1) % 4 == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Add(),
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                },
              )
            : Center(child: CircularProgressIndicator());
      },
      future: getResponse(context),
    );
  }
}

class MyItems extends StatelessWidget {
  final int position;
  final List<Currency> currency;

  const MyItems(this.position, this.currency, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        boxShadow: <BoxShadow>[BoxShadow(blurRadius: 1.0, color: Colors.grey)],
        borderRadius: BorderRadius.all(Radius.circular(40)),
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            currency[position].tittle!,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            currency[position].price!,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            currency[position].changes!,
            style: currency[position].status == "n"
                ? Theme.of(context).textTheme.displaySmall
                : Theme.of(context).textTheme.displayLarge,
          ),
        ],
      ),
    );
  }
}

class Add extends StatelessWidget {
  const Add({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 25,
      decoration: BoxDecoration(
        boxShadow: <BoxShadow>[BoxShadow(blurRadius: 1.0, color: Colors.grey)],
        borderRadius: BorderRadius.all(Radius.circular(40)),
        color: Colors.red,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text("تبلیغ", style: Theme.of(context).textTheme.headlineLarge),
        ],
      ),
    );
  }
}

void showSnackBar(BuildContext context, String msg) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.green));
}

String getTime() {
  DateTime now = DateTime.now();
  return DateFormat("kk:mm:ss").format(now);
}
