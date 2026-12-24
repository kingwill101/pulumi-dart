// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_reference.dart';
import 'sku.dart';

/// {@template pulumi_devcenter_dev_box_definition_args_doc}
/// The set of arguments for DevBoxDefinition.
/// {@endtemplate}
/// {@macro pulumi_devcenter_dev_box_definition_args_doc}
class const DevBoxDefinitionArgs({
  /// The name of the Dev Box definition.
  final pulumi.Input<String?>? devBoxDefinitionName,

  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// Indicates whether Dev Boxes created with this definition are capable of hibernation. Not all images are capable of supporting hibernation. To find out more see https://aka.ms/devbox/hibernate
  final pulumi.Input<dynamic>? hibernateSupport,

  /// Image reference information.
  required final pulumi.Input<ImageReference> imageReference,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The storage type used for the Operating System disk of Dev Boxes created using this definition.
  final pulumi.Input<String?>? osStorageType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU for Dev Boxes created using this definition.
  required final pulumi.Input<Sku> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devBoxDefinitionName': ?devBoxDefinitionName,
      'devCenterName': devCenterName,
      'hibernateSupport': ?hibernateSupport,
      'imageReference':
          pulumi.Input.mapInputValue<ImageReference, Map<String, dynamic>>(
            imageReference,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'osStorageType': ?osStorageType,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devBoxDefinitionName: pulumi.decodeOptionalInput(
        map['devBoxDefinitionName'],
        pulumi.decodeString,
      ),
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      hibernateSupport: pulumi.decodeOptionalInput(
        map['hibernateSupport'],
        (value) => value,
      ),
      imageReference: pulumi.decodeObjectInput(
        map['imageReference'],
        ImageReference.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      osStorageType: pulumi.decodeOptionalInput(
        map['osStorageType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
