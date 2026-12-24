// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDevBoxDefinition.
class const GetDevBoxDefinitionResult({
  final String? devCenterId,

  /// Whether Dev Boxes created with this definition are capable of hibernation.
  final bool? hibernateSupportEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ID of the image for the Dev Center Dev Box Definition.
  final String? imageReferenceId,

  /// The Azure Region where the Dev Center Dev Box Definition exists.
  final String? location,
  final String? name,

  /// The name of the SKU for the Dev Center Dev Box Definition.
  final String? skuName,

  /// A mapping of tags assigned to the Dev Center Dev Box Definition.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterId': ?devCenterId,
      'hibernateSupportEnabled': ?hibernateSupportEnabled,
      'id': ?id,
      'imageReferenceId': ?imageReferenceId,
      'location': ?location,
      'name': ?name,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterId: pulumi.decodeOptional(
        map['devCenterId'],
        pulumi.decodeString,
      ),
      hibernateSupportEnabled: pulumi.decodeOptional(
        map['hibernateSupportEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageReferenceId: pulumi.decodeOptional(
        map['imageReferenceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
