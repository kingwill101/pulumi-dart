// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Binding resource properties payload
class const BindingResourcePropertiesResponse({
  /// Binding parameters of the Binding resource
  final pulumi.Input<Map<String, String>?>? bindingParameters,

  /// Creation time of the Binding resource
  required final pulumi.Input<String> createdAt,

  /// The generated Spring Boot property file for this binding. The secret will be deducted.
  required final pulumi.Input<String> generatedProperties,

  /// The key of the bound resource
  final pulumi.Input<String?>? key,

  /// The Azure resource id of the bound resource
  final pulumi.Input<String?>? resourceId,

  /// The name of the bound resource
  required final pulumi.Input<String> resourceName,

  /// The standard Azure resource type of the bound resource
  required final pulumi.Input<String> resourceType,

  /// Update time of the Binding resource
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingParameters': ?bindingParameters,
      'createdAt': createdAt,
      'generatedProperties': generatedProperties,
      'key': ?key,
      'resourceId': ?resourceId,
      'resourceName': resourceName,
      'resourceType': resourceType,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingParameters: pulumi.decodeOptionalInput(
        map['bindingParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      generatedProperties: pulumi.decodeInput(
        map['generatedProperties'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
