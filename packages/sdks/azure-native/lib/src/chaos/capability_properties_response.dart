// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model that represents the Capability properties model.
class const CapabilityPropertiesResponse({
  /// Localized string of the description.
  required final pulumi.Input<String> description,

  /// URL to retrieve JSON schema of the Capability parameters.
  required final pulumi.Input<String> parametersSchema,

  /// String of the Publisher that this Capability extends.
  required final pulumi.Input<String> publisher,

  /// String of the Target Type that this Capability extends.
  required final pulumi.Input<String> targetType,

  /// String of the URN for this Capability Type.
  required final pulumi.Input<String> urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'parametersSchema': parametersSchema,
      'publisher': publisher,
      'targetType': targetType,
      'urn': urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      parametersSchema: pulumi.decodeInput(
        map['parametersSchema'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      targetType: pulumi.decodeInput(map['targetType'], pulumi.decodeString),
      urn: pulumi.decodeInput(map['urn'], pulumi.decodeString),
    );
  }
}
