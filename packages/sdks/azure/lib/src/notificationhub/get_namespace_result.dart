// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_namespace_sku.dart';

/// Result data returned by getNamespace.
class const GetNamespaceResult({
  /// Is this Notification Hub Namespace enabled?
  final bool? enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region in which this Notification Hub Namespace exists.
  final String? location,

  /// The name of the SKU to use for this Notification Hub Namespace. Possible values are `Free`, `Basic` or `Standard.`
  final String? name,

  /// The Type of Namespace, such as `Messaging` or `NotificationHub`.
  final String? namespaceType,
  final String? resourceGroupName,
  final String? servicebusEndpoint,

  /// A `sku` block as defined below.
  final GetNamespaceSku? sku,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'namespaceType': ?namespaceType,
      'resourceGroupName': ?resourceGroupName,
      'servicebusEndpoint': ?servicebusEndpoint,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceType: pulumi.decodeOptional(
        map['namespaceType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servicebusEndpoint: pulumi.decodeOptional(
        map['servicebusEndpoint'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], GetNamespaceSku.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
