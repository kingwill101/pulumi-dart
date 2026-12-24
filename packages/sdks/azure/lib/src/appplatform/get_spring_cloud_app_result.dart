// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spring_cloud_app_identity.dart';
import 'get_spring_cloud_app_persistent_disk.dart';

/// Result data returned by getSpringCloudApp.
class const GetSpringCloudAppResult({
  /// The Fully Qualified DNS Name.
  final String? fqdn,

  /// Is only HTTPS allowed?
  final bool? httpsOnly,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetSpringCloudAppIdentity>? identities,

  /// Does the Spring Cloud Application have public endpoint?
  final bool? isPublic,
  final String? name,

  /// A `persistentDisk` block as defined below.
  final List<GetSpringCloudAppPersistentDisk>? persistentDisks,
  final String? resourceGroupName,
  final String? serviceName,

  /// Is End to End TLS Enabled?
  final bool? tlsEnabled,

  /// The public endpoint of the Spring Cloud Application.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'httpsOnly': ?httpsOnly,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSpringCloudAppIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'isPublic': ?isPublic,
      'name': ?name,
      'persistentDisks': ?switch (persistentDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSpringCloudAppPersistentDisk,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'serviceName': ?serviceName,
      'tlsEnabled': ?tlsEnabled,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      httpsOnly: pulumi.decodeOptional(map['httpsOnly'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetSpringCloudAppIdentity.fromMap),
      ),
      isPublic: pulumi.decodeOptional(map['isPublic'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      persistentDisks: pulumi.decodeOptional(
        map['persistentDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSpringCloudAppPersistentDisk.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      tlsEnabled: pulumi.decodeOptional(map['tlsEnabled'], pulumi.decodeBool),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
