// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetMetadata({
  /// Services that this ruleset has declarations for (e.g., "cloud.firestore"). There may be 0+ of these.
  final pulumi.Input<List<String>?>? services,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'services': ?services};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
