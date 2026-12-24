// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntryGcsFilesetSpecSampleGcsFileSpec({
  /// The full file path
  final pulumi.Input<String?>? filePath,

  /// The size of the file, in bytes.
  final pulumi.Input<int?>? sizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filePath': ?filePath, 'sizeBytes': ?sizeBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
      sizeBytes: pulumi.decodeOptionalInput(map['sizeBytes'], pulumi.decodeInt),
    );
  }
}
