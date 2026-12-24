// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters schema of integration account map.
class const IntegrationAccountMapPropertiesResponseParametersSchema({
  /// The reference name.
  final pulumi.Input<String?>? ref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ref': ?ref};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
    );
  }
}
