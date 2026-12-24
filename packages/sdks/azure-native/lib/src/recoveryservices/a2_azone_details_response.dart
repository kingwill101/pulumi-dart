// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Zone details data.
class const A2AZoneDetailsResponse({
  /// Source zone info.
  final pulumi.Input<String?>? source,

  /// The target zone info.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'source': ?source, 'target': ?target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
