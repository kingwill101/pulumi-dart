// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of Cognitive Services Project'.
class const ProjectPropertiesResponse({
  /// The description of the Cognitive Services Project.
  final pulumi.Input<String?>? description,

  /// The display name of the Cognitive Services Project.
  final pulumi.Input<String?>? displayName,

  /// The list of endpoint for this Cognitive Services Project.
  required final pulumi.Input<Map<String, String>> endpoints,

  /// Indicates whether the project is the default project for the account.
  required final pulumi.Input<bool> isDefault,

  /// Gets the status of the cognitive services project at the time the operation was called.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'endpoints': endpoints,
      'isDefault': isDefault,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
