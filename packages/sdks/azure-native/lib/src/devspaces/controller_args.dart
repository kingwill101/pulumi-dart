// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';

/// {@template pulumi_devspaces_controller_args_doc}
/// The set of arguments for Controller.
/// {@endtemplate}
/// {@macro pulumi_devspaces_controller_args_doc}
class const ControllerArgs({
  /// Region where the Azure resource is located.
  final pulumi.Input<String?>? location,

  /// Name of the resource.
  final pulumi.Input<String?>? name,

  /// Resource group to which the resource belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// Model representing SKU for Azure Dev Spaces Controller.
  required final pulumi.Input<Sku> sku,

  /// Tags for the Azure resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Credentials of the target container host (base64).
  required final pulumi.Input<String> targetContainerHostCredentialsBase64,

  /// Resource ID of the target container host
  required final pulumi.Input<String> targetContainerHostResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'targetContainerHostCredentialsBase64':
          targetContainerHostCredentialsBase64,
      'targetContainerHostResourceId': targetContainerHostResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetContainerHostCredentialsBase64: pulumi.decodeInput(
        map['targetContainerHostCredentialsBase64'],
        pulumi.decodeString,
      ),
      targetContainerHostResourceId: pulumi.decodeInput(
        map['targetContainerHostResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
