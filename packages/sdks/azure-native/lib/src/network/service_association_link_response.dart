// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceAssociationLink resource.
class const ServiceAssociationLinkResponse({
  /// If true, the resource can be deleted.
  final pulumi.Input<bool?>? allowDelete,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Link to the external resource.
  final pulumi.Input<String?>? link,

  /// Resource type of the linked resource.
  final pulumi.Input<String?>? linkedResourceType,

  /// A list of locations.
  final pulumi.Input<List<String>?>? locations,

  /// Name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the service association link resource.
  required final pulumi.Input<String> provisioningState,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowDelete': ?allowDelete,
      'etag': etag,
      'id': ?id,
      'link': ?link,
      'linkedResourceType': ?linkedResourceType,
      'locations': ?locations,
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowDelete: pulumi.decodeOptionalInput(
        map['allowDelete'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      link: pulumi.decodeOptionalInput(map['link'], pulumi.decodeString),
      linkedResourceType: pulumi.decodeOptionalInput(
        map['linkedResourceType'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
