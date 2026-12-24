// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Library requirements for a Big Data pool powered by Apache Spark
class const LibraryRequirementsResponse({
  /// The library requirements.
  final pulumi.Input<String?>? content,

  /// The filename of the library requirements file.
  final pulumi.Input<String?>? filename,

  /// The last update time of the library requirements file.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'filename': ?filename,
      'time': time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
