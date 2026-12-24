// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the properties for manual resolution.
class const ManualResolutionPropertiesResponse({
  /// Gets or sets the target resource ARM ID of the dependent resource if the resource type is Manual.
  final pulumi.Input<String?>? targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetId': ?targetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
    );
  }
}
