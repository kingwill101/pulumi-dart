// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_bridge_appliance_identity.dart';

/// Result data returned by getResourceBridgeAppliance.
class const GetResourceBridgeApplianceResult({
  /// Fabric/Infrastructure for this Arc Resource Bridge Appliance.
  final String? distro,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetResourceBridgeApplianceIdentity>? identities,

  /// The infrastructure provider about the connected Arc Resource Bridge Appliance.
  final String? infrastructureProvider,

  /// The Azure Region where the Arc Resource Bridge Appliance exists.
  final String? location,
  final String? name,

  /// RSA public key in PKCS1 format encoded in base64.
  final String? publicKeyBase64,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the Arc Resource Bridge Appliance.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distro': ?distro,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourceBridgeApplianceIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'infrastructureProvider': ?infrastructureProvider,
      'location': ?location,
      'name': ?name,
      'publicKeyBase64': ?publicKeyBase64,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distro: pulumi.decodeOptional(map['distro'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourceBridgeApplianceIdentity.fromMap,
        ),
      ),
      infrastructureProvider: pulumi.decodeOptional(
        map['infrastructureProvider'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicKeyBase64: pulumi.decodeOptional(
        map['publicKeyBase64'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
