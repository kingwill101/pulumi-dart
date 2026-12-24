// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_dev_box_definition_dev_box_definition_args_doc}
/// The set of arguments for DevBoxDefinition.
/// {@endtemplate}
/// {@macro pulumi_devcenter_dev_box_definition_dev_box_definition_args_doc}
class const DevBoxDefinitionArgs({
  /// The ID of the associated Dev Center. Changing this forces a new resource to be created.
  required final pulumi.Input<String> devCenterId,

  /// Whether the Dev Boxes created with this definition are capable of hibernation. Defaults to `false`.
  ///
  /// &gt; **Note:** Not all images are capable of supporting hibernation, for more information see https://aka.ms/devbox/hibernate.
  final pulumi.Input<bool?>? hibernateSupportEnabled,

  /// The ID of the image for the Dev Center Dev Box Definition.
  required final pulumi.Input<String> imageReferenceId,

  /// The Azure Region where the Dev Center Dev Box Definition should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of this Dev Center Dev Box Definition. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the SKU for the Dev Center Dev Box Definition.
  required final pulumi.Input<String> skuName,

  /// A mapping of tags which should be assigned to the Dev Center Dev Box Definition.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterId': devCenterId,
      'hibernateSupportEnabled': ?hibernateSupportEnabled,
      'imageReferenceId': imageReferenceId,
      'location': ?location,
      'name': ?name,
      'skuName': skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterId: pulumi.decodeInput(map['devCenterId'], pulumi.decodeString),
      hibernateSupportEnabled: pulumi.decodeOptionalInput(
        map['hibernateSupportEnabled'],
        pulumi.decodeBool,
      ),
      imageReferenceId: pulumi.decodeInput(
        map['imageReferenceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
