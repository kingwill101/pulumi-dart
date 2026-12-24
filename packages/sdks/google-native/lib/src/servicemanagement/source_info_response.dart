// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Source information used to create a Service Config
class const SourceInfoResponse({
  /// All files used during config generation.
  required final pulumi.Input<List<Map<String, String>>> sourceFiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceFiles': sourceFiles};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceFiles: pulumi.decodeInput(
        map['sourceFiles'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
