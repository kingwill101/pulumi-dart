// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicefabricmesh_secret_value_args_doc}
/// The set of arguments for SecretValue.
/// {@endtemplate}
/// {@macro pulumi_servicefabricmesh_secret_value_args_doc}
class const SecretValueArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Azure resource group name
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the secret resource.
  required final pulumi.Input<String> secretResourceName,

  /// The name of the secret resource value which is typically the version identifier for the value.
  final pulumi.Input<String?>? secretValueResourceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The actual value of the secret.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'secretResourceName': secretResourceName,
      'secretValueResourceName': ?secretValueResourceName,
      'tags': ?tags,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretResourceName: pulumi.decodeInput(
        map['secretResourceName'],
        pulumi.decodeString,
      ),
      secretValueResourceName: pulumi.decodeOptionalInput(
        map['secretValueResourceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
