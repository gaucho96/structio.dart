import 'dart:io';

void /* main */printHierarchy(List<String> args) async {

    List<String> argv = Directory('.')
        .absolute
        .path
        .split(Platform.pathSeparator)
        .reversed
        .toList();
    print("${argv[1]}${Platform.pathSeparator}");
    
    // Check if the stream is empty
    Directory Dirent = Directory('.');
    List<FileSystemEntity> dirent = await Dirent.list(recursive: true).toList();
    if (dirent.isNotEmpty) {

        await for ( var Dir in Dirent.list(recursive: true) ) {

          if ( await FileSystemEntity.isDirectory(Dir.path) ) {
            /* print(await FileStat.statSync(Dir.path).type.toString() == 'directory'); */// # true
            print(getDirLength(argv[1]) + Dir.path/* .replaceFirst(RegExp(r'.'), "DIR:") */);
            /* print(Dir.path.split(Platform.pathSeparator)); */
          }
          else if (await FileSystemEntity.isFile(Dir.path)) {
            final dirname = Dir.path.split(Platform.pathSeparator).sublist(0, Dir.path.split(Platform.pathSeparator).length-1);
            // print(dirname.join(Platform.pathSeparator)/* .length */);
            final filename = Dir.path.split(Platform.pathSeparator).last;
            print("${getDirLength(argv[1] + dirname.join(Platform.pathSeparator))}${Platform.pathSeparator}${filename}");
          } 
          else {
              /* Handle default case... */
              return;
          }

        }

    }

}

String getDirLength(String input) {
  return '\u00A0' * input.length;
}