// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represent a parameter with constrains and metadata.
class const ParameterDefinitionResponse({
  /// Array of allowed values for this parameter.
  final pulumi.Input<List<dynamic>?>? allowedValues,

  /// Default Value for this parameter.
  final pulumi.Input<dynamic>? defaultValue,

  /// Description of this parameter/resourceGroup.
  final pulumi.Input<String?>? description,

  /// DisplayName of this parameter/resourceGroup.
  final pulumi.Input<String?>? displayName,

  /// StrongType for UI to render rich experience during blueprint assignment. Supported strong types are resourceType, principalId and location.
  final pulumi.Input<String?>? strongType,

  /// Allowed data types for Resource Manager template parameters.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': ?allowedValues,
      'defaultValue': ?defaultValue,
      'description': ?description,
      'displayName': ?displayName,
      'strongType': ?strongType,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeOptionalInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        (value) => value,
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
