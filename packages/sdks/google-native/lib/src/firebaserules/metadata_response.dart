// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a Ruleset.
class const MetadataResponse({
  /// Services that this ruleset has declarations for (e.g., "cloud.firestore"). There may be 0+ of these.
  required final pulumi.Input<List<String>> services,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'services': services};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      services: pulumi.decodeInput(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
