import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:widgets_to_image/widgets_to_image.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'flutter_flow_theme.dart';

final WidgetsToImageController _basicController = WidgetsToImageController();
Uint8List? imageBytes;

void main() {
  runApp(const MyApp());
}

const List<String> letters = [
  'a',
  'b',
  'c',
  'd',
  'e',
  'f',
  'g',
  'h',
  'i',
  'j',
  'k',
  'l',
  'm',
  'n',
  'o',
  'p',
  'q',
  'r',
  's',
  't',
  'u',
  'v',
  'w',
  'x',
  'y',
  'z',
  '.',
  ',',
  ';',
  '(',
  ')',
  ',',
];

const List<int> colorValues = [
  0xFFE95350,
  0xFFE9744F,
  0xFFE9A050,
  0xFFE9CD52,
  0xFFE9E457,
  0xFFE0E85D,
  0xFFCBE860,
  0xFFAEE864,
  0xFF8BE867,
  0xFF64E892,
  0xFF66E8BB,
  0xFF68E8D8,
  0xFF6ACDE8,
  0xFF688EE8,
  0xFF676FE8,
  0xFF5A4AE9,
  0xFF7F2AED,
  0xFFBC28EE,
  0xFFB571E8,
  0xFFC48EE9,
  0xFFDCA2EC,
  0xFFEA8BD2,
  0xFFE8679F,
  0xFFEA4269,
  0xFFE8728D,
  0xFFFF0017,
  0xFF595959,
  0xFFA6A6A6,
  0xFFBFBFBF,
  0xFF156082,
  0xFF156082,
  0xFF808080,
];

const String poem = '''
Apples

When I think of an apple,
I think of the crunch
as I munch,
and how they are golden,
or red, or green, or ripe,
or yellow, or stewed,
who’d
think there were so many types?

And right now I have a hunch,
that you think I eat apples
for lunch.
Well yes, they’re a treat
in a cake, or a tart
or a turnover, crumble or pie,
which is why,
I do love them for lunch a la carte.
''';

const int gridWidth = 50;
const int gridHeight = 40;
const double cellWidth = 22;
const double cellHeight = 30;

List<Widget> grid = [];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Poem',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Poem'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Color mapLetterToColor(String s) {
    if (s.length != 1) {
      return Colors.white;
    }
    Color c = Colors.white;
    for (int i = 0; i < letters.length; i++) {
      if (s == letters[i]) {
        c = Color(colorValues[i]);
        break;
      }
    }
    print('(PP1)${s}....${c}');
    return c;
  }

  void _showSnackBar(String message, IconData icon, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError
            ? Theme.of(context).colorScheme.error
            : Theme.of(context).colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Future<void> _captureBasic() async {
    try {
      final bytes = await _basicController.capturePng(pixelRatio: 2.0);
      setState(() => imageBytes = bytes);
      if (bytes != null) {
        _showSnackBar('✅ Basic capture completed!', Icons.check_circle);
      }
    } catch (e) {
      _showSnackBar('❌ Capture failed: $e', Icons.error, isError: true);
    }
  }

  TextEditingController? titleController = TextEditingController(text: '');
  TextEditingController? poemController = TextEditingController(text: '');
  TextEditingController? footerController = TextEditingController(text: '');

  void popup() {
    showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        // currentCachedHyperbookIndex = getCurrentHyperbookIndex(widget.hyperbook!);
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text('Setup'),
              content: Container(
                width: MediaQuery.sizeOf(context).width * 0.85,
                child: Column(
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: InputDecoration(
                        labelText: 'Title',
                        labelStyle: FlutterFlowTheme.of(context).bodyMedium
                            .override(
                              fontFamily: 'Lexend Deca',
                              color: const Color(0xFF95A1AC),
                              fontSize: 14.0,
                              fontWeight: FontWeight.normal,
                            ),
                        hintText: 'Poem title...',
                        hintStyle: FlutterFlowTheme.of(context).bodyMedium
                            .override(
                              fontFamily: 'Lexend Deca',
                              color: const Color(0xFF95A1AC),
                              fontSize: 14.0,
                              fontWeight: FontWeight.normal,
                            ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0xFFDBE2E7),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0x00000000),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0x00000000),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0x00000000),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                    ),
                    Divider(),
                    Container(
                      constraints: BoxConstraints(maxHeight: 200),
                      child: TextField(controller: poemController,
                        maxLines: null,
                        decoration: InputDecoration(
                          labelText: 'Poem',
                          labelStyle: FlutterFlowTheme.of(context).bodyMedium
                              .override(
                            fontFamily: 'Lexend Deca',
                            color: const Color(0xFF95A1AC),
                            fontSize: 14.0,
                            fontWeight: FontWeight.normal,
                          ),
                          hintText: 'Enter poem text...',
                          hintStyle: FlutterFlowTheme.of(context).bodyMedium
                              .override(
                            fontFamily: 'Lexend Deca',
                            color: const Color(0xFF95A1AC),
                            fontSize: 14.0,
                            fontWeight: FontWeight.normal,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0xFFDBE2E7),
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0x00000000),
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0x00000000),
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0x00000000),
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),),
                    ),
                    Divider(),
                    TextField(controller: footerController,
                      decoration: InputDecoration(
                        labelText: 'Footer',
                        labelStyle: FlutterFlowTheme.of(context).bodyMedium
                            .override(
                          fontFamily: 'Lexend Deca',
                          color: const Color(0xFF95A1AC),
                          fontSize: 14.0,
                          fontWeight: FontWeight.normal,
                        ),
                        hintText: 'Footer...',
                        hintStyle: FlutterFlowTheme.of(context).bodyMedium
                            .override(
                          fontFamily: 'Lexend Deca',
                          color: const Color(0xFF95A1AC),
                          fontSize: 14.0,
                          fontWeight: FontWeight.normal,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0xFFDBE2E7),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0x00000000),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0x00000000),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0x00000000),
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),),
                    ElevatedButton(
                      child: Text('Submit'),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> generate() async {
    grid.clear();

    int i = 0;
    for (int y = 0; y < gridHeight; y++) {
      List<Widget> row = [];
      row.clear();
      for (int x = 0; x < gridWidth; x++) {
        if (i >= poem.length) {
          break;
        }
        if (poem[i] == '\n') {
          grid.add(Row(children: row));
          i++;
          break;
        }
        String p = poem[i];
        Color c = Colors.grey;
        for (int k = 0; k < letters.length; k++) {
          if (p == letters[k]) {
            c = Color(colorValues[k]);
            break;
          }
        }
        row.add(
          SizedBox(
            width: cellWidth,
            height: cellHeight,
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  Text(poem[i]),
                  Expanded(
                    child: Container(width: cellWidth - 1, color: c),
                  ),
                ],
              ),
            ),
          ),
        );
        print('(PP3)${x}£${y}>${i}|${poem[i]}');
        i++;
      }
      if (i > poem.length) {
        break;
      }
      // grid.add(Row(children: row));
      print('(PP4)${y}>${i}*${grid.length}');
    }
    print('(PP2)${grid.length}');
    setState(() {});
    await _captureBasic();
    print('(PP5)${imageBytes!.length}');
    final dir = await getDownloadsDirectory();
    final myImagePath = dir!.path + "/poem.jpg";
    File imageFile = File(myImagePath);
    if (!await imageFile.exists()) {
      imageFile.create(recursive: true);
    }
    await File(myImagePath).writeAsBytes(imageBytes!);
  }

  // static Map<int, Color> colorMap = {1: Colors.amber, 2: Colors.lime};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          ElevatedButton(onPressed: popup, child: Text('Setup')),
          SizedBox(width: 20),
          ElevatedButton(onPressed: generate, child: Text('Generate')),
        ],
      ),
      body: Center(
        child: WidgetsToImage(
          controller: _basicController,
          child: Container(
            width: 1000,
            // height: 500,
            child: Column(children: grid),
            decoration: BoxDecoration(
              border: Border.all(width: 1, color: Colors.black),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await generate();
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
