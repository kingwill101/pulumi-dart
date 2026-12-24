// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// General metadata for the parameter.
class const ParameterDefinitionsValueResponseMetadata({
  /// Set to true to have Azure portal create role assignments on the resource ID or resource scope value of this parameter during policy assignment. This property is useful in case you wish to assign permissions outside the assignment scope.
  final pulumi.Input<bool?>? assignPermissions,

  /// The description of the parameter.
  final pulumi.Input<String?>? description,

  /// The display name for the parameter.
  final pulumi.Input<String?>? displayName,

  /// Used when assigning the policy definition through the portal. Provides a context aware list of values for the user to choose from.
  final pulumi.Input<String?>? strongType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignPermissions': ?assignPermissions,
      'description': ?description,
      'displayName': ?displayName,
      'strongType': ?strongType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignPermissions: pulumi.decodeOptionalInput(
        map['assignPermissions'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      strongType: pulumi.decodeOptionalInput(
        map['strongType'],
        pulumi.decodeString,
      ),
    );
  }
}
