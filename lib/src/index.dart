import 'dart:io';

Future<void> printHierarchy(List<String> args) async {
  final pathSegments = Directory(
    '.',
  ).absolute.path.split(Platform.pathSeparator).reversed.toList();
  final rootName = pathSegments[1];
  print('$rootName${Platform.pathSeparator}');

  final ignoredDirectories = await _loadIgnoredDirectories();
  await _printDirectory(Directory('.'), '', rootName, ignoredDirectories);
}

Future<void> _printDirectory(
  Directory directory,
  String parentRelativePath,
  String rootName,
  Set<String> ignoredDirectories,
) async {
  await for (final entity in directory.list()) {
    final name = entity.path.split(Platform.pathSeparator).last;
    final relativePath = parentRelativePath.isEmpty
        ? name
        : '$parentRelativePath/$name';

    if (await FileSystemEntity.isDirectory(entity.path)) {
      if (_isIgnoredDirectory(name, relativePath, ignoredDirectories)) {
        continue;
      }
      print('${getDirLength(rootName)}${entity.path}');
      await _printDirectory(
        Directory(entity.path),
        relativePath,
        rootName,
        ignoredDirectories,
      );
    } else if (await FileSystemEntity.isFile(entity.path)) {
      final pathParts = entity.path.split(Platform.pathSeparator);
      final dirname = pathParts.sublist(0, pathParts.length - 1);
      print(
        '${getDirLength(rootName + dirname.join(Platform.pathSeparator))}'
        '${Platform.pathSeparator}$name',
      );
    } else {
      return;
    }
  }
}

String getDirLength(String input) {
  return '\u00A0' * input.length;
}

Future<Set<String>> _loadIgnoredDirectories() async {
  final ignoreFile = File('.structiognore');
  if (!await ignoreFile.exists()) {
    return <String>{};
  }

  final lines = await ignoreFile.readAsLines();
  return lines
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty && !line.startsWith('#'))
      .map((line) => line.replaceAll(r'\', '/'))
      .toSet();
}

bool _isIgnoredDirectory(
  String name,
  String relativePath,
  Set<String> ignoredDirectories,
) {
  return name == '.git' ||
      ignoredDirectories.contains(name) ||
      ignoredDirectories.contains(relativePath);
}
