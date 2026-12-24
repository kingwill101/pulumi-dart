// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssetsExportJobRecentExecutionResultOutputFileEntryXlsxOutputFileSignedUri({
  /// (Output)
  /// Name of the file the Signed URI references.
  final pulumi.Input<String?>? file,

  /// (Output)
  /// Download URI for the file.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'file': ?file, 'uri': ?uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
