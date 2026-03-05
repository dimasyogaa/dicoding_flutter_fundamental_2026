import 'package:flutter/material.dart';
import 'package:latihan_filestorage/provider/file_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _fileNameController = TextEditingController();
  final _contentsController = TextEditingController();

  final _textStyle = const TextStyle(fontSize: 14);

  @override
  void dispose() {
    _fileNameController.dispose();
    _contentsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Read-Write File'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: _createNewFile,
                      child: Text('New File', style: _textStyle),
                    ),
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: _openFile,
                      child: Text('Open File', style: _textStyle),
                    ),
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: _saveFile,
                      child: Text('Save File', style: _textStyle),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _fileNameController,
                      style: _textStyle,
                      decoration: const InputDecoration(
                        hintText: "File name.txt",
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox.square(dimension: 16),
              TextField(
                controller: _contentsController,
                maxLines: null,
                minLines: 6,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: "Input your text here.",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _createNewFile() {
    _fileNameController.clear();
    _contentsController.clear();
  }

  void _saveFile() async {
    String fileName = _fileNameController.text;
    final contents = _contentsController.text;

    if (fileName.isEmpty || contents.isEmpty) {
      showSnackBar('File name and contents are required');
      return;
    }

    if (!fileName.endsWith('.txt')) {
      fileName += '.txt';
    }

    await Provider.of<FileProvider>(
      context,
      listen: false,
    ).saveFile(fileName, contents);

    _fileNameController.clear();
    _contentsController.clear();

    showSnackBar('File saved successfully');
  }

  Future<String?> openListOfFileName() async {
    final fileProvider = context.read<FileProvider>();
    await fileProvider.getAllFilesInDirectory();
    final listOfFile = fileProvider.filesName;

    String? result;
    if (mounted) {
      result = await showDialog(
        context: context,
        builder: (context) {
          return SimpleDialog(
            title: const Text('Select the file'),
            children: listOfFile
                .map(
                  (file) => SimpleDialogOption(
                    onPressed: () {
                      Navigator.pop(context, file);
                    },
                    child: Text(file),
                  ),
                )
                .toList(),
          );
        },
      );
    }
    return result;
  }

  void _openFile() async {
    final fileProvider = context.read<FileProvider>();
    final filename = (await openListOfFileName()) ?? "";

    if (filename.isNotEmpty) {
      await fileProvider.readFile(filename);

      _fileNameController.text = filename;
      _contentsController.text = fileProvider.contents ?? "";
      showSnackBar(fileProvider.message);
    }
  }

  void showSnackBar(String text) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    scaffoldMessenger.showSnackBar(SnackBar(content: Text(text)));
  }
}
