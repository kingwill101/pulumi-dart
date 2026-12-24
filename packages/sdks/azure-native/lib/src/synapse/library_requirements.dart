// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Library requirements for a Big Data pool powered by Apache Spark
class const LibraryRequirements({
  /// The library requirements.
  final pulumi.Input<String?>? content,

  /// The filename of the library requirements file.
  final pulumi.Input<String?>? filename,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': ?content, 'filename': ?filename};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
    );
  }
}
