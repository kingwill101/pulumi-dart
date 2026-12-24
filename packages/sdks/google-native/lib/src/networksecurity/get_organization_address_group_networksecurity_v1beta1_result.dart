// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrganizationAddressGroup.
class const GetOrganizationAddressGroupNetworksecurityV1beta1Result({
  /// Capacity of the Address Group
  final int? capacity,

  /// The timestamp when the resource was created.
  final String? createTime,

  /// Optional. Free-text description of the resource.
  final String? description,

  /// Optional. List of items.
  final List<String>? items,

  /// Optional. Set of label tags associated with the AddressGroup resource.
  final Map<String, String>? labels,

  /// Name of the AddressGroup resource. It matches pattern `projects/*/locations/{location}/addressGroups/`.
  final String? name,

  /// Server-defined fully-qualified URL for this resource.
  final String? selfLink,

  /// The type of the Address Group. Possible values are "IPv4" or "IPV6".
  final String? type,

  /// The timestamp when the resource was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'createTime': ?createTime,
      'description': ?description,
      'items': ?items,
      'labels': ?labels,
      'name': ?name,
      'selfLink': ?selfLink,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptional(map['capacity'], pulumi.decodeInt),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      items: pulumi.decodeOptional(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
