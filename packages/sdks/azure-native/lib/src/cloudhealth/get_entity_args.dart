// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudhealth_get_entity_args_doc}
/// Arguments for getEntity.
/// {@endtemplate}
/// {@macro pulumi_cloudhealth_get_entity_args_doc}
class const GetEntityArgs({
  /// Name of the entity. Must be unique within a health model.
  required final pulumi.Input<String> entityName,

  /// Name of health model resource
  required final pulumi.Input<String> healthModelName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityName': entityName,
      'healthModelName': healthModelName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityName: pulumi.decodeInput(map['entityName'], pulumi.decodeString),
      healthModelName: pulumi.decodeInput(
        map['healthModelName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
