// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InputMapping creates a 'virtual' property that will be injected into the properties before sending the request to the underlying API.
class const InputMappingResponseDeploymentmanagerV2beta({
  /// The name of the field that is going to be injected.
  required final pulumi.Input<String> fieldName,

  /// The location where this mapping applies.
  required final pulumi.Input<String> location,

  /// Regex to evaluate on method to decide if input applies.
  required final pulumi.Input<String> methodMatch,

  /// A jsonPath expression to select an element.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldName': fieldName,
      'location': location,
      'methodMatch': methodMatch,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldName: pulumi.decodeInput(map['fieldName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      methodMatch: pulumi.decodeInput(map['methodMatch'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
