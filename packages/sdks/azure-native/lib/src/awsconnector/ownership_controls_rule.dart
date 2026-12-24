// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of OwnershipControlsRule
class const OwnershipControlsRule({
  /// Specifies an object ownership rule.
  final pulumi.Input<dynamic>? objectOwnership,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectOwnership': ?objectOwnership};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectOwnership: pulumi.decodeOptionalInput(
        map['objectOwnership'],
        (value) => value,
      ),
    );
  }
}
