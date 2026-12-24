// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegistry.
class const GetRegistryResult({
  /// Is the Administrator account enabled for this Container Registry.
  final bool? adminEnabled,

  /// The Password associated with the Container Registry Admin account - if the admin account is enabled.
  final String? adminPassword,

  /// The Username associated with the Container Registry Admin account - if the admin account is enabled.
  final String? adminUsername,

  /// Whether dedicated data endpoints for this Container Registry are enabled?
  final bool? dataEndpointEnabled,

  /// A set of data endpoint hostnames associated with the container registry if data endpoints are enabled.
  final List<String>? dataEndpointHostNames,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region in which this Container Registry exists.
  final String? location,

  /// The URL that can be used to log into the container registry.
  final String? loginServer,
  final String? name,
  final String? resourceGroupName,

  /// The SKU of this Container Registry, such as `Basic`.
  final String? sku,

  /// A map of tags assigned to the Container Registry.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminEnabled': ?adminEnabled,
      'adminPassword': ?adminPassword,
      'adminUsername': ?adminUsername,
      'dataEndpointEnabled': ?dataEndpointEnabled,
      'dataEndpointHostNames': ?dataEndpointHostNames,
      'id': ?id,
      'location': ?location,
      'loginServer': ?loginServer,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminEnabled: pulumi.decodeOptional(
        map['adminEnabled'],
        pulumi.decodeBool,
      ),
      adminPassword: pulumi.decodeOptional(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminUsername: pulumi.decodeOptional(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      dataEndpointEnabled: pulumi.decodeOptional(
        map['dataEndpointEnabled'],
        pulumi.decodeBool,
      ),
      dataEndpointHostNames: pulumi.decodeOptional(
        map['dataEndpointHostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      loginServer: pulumi.decodeOptional(
        map['loginServer'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
