// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details for the custom naming convention override for a specific resource type.
class const CustomNamingConventionResponse({
  /// The custom naming formula for the resource type.
  required final pulumi.Input<String> formula,

  /// The type of the resource.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'formula': formula, 'resourceType': resourceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      formula: pulumi.decodeInput(map['formula'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
