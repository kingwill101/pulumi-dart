// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AssetFileContent {
  /// Base64-encoded binary file content. Use `filebase64()` to load a local file.
  final pulumi.Input<String?>? bytes;
  /// Text file content.
  final pulumi.Input<String?>? text;

  /// Creates a new [AssetFileContent].
  /// [bytes] Base64-encoded binary file content. Use `filebase64()` to load a local file.
  /// [text] Text file content.
  const AssetFileContent({
    this.bytes,
    this.text,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bytes': ?bytes,
      'text': ?text,
    };
  }

  factory AssetFileContent.fromMap(Map<String, dynamic> map) {
    return AssetFileContent(
      bytes: (() { final guardedValue = map['bytes']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      text: (() { final guardedValue = map['text']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
