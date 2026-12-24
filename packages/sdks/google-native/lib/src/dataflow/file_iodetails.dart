// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a File connector used by the job.
class const FileIODetails({
  /// File Pattern used to access files by the connector.
  final pulumi.Input<String?>? filePattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filePattern': ?filePattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePattern: pulumi.decodeOptionalInput(
        map['filePattern'],
        pulumi.decodeString,
      ),
    );
  }
}
