// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_volume_group_encryption.dart';
import 'get_volume_group_identity.dart';
import 'get_volume_group_network_rule.dart';

/// Result data returned by getVolumeGroup.
class const GetVolumeGroupResult({
  final String? elasticSanId,

  /// The type of the key used to encrypt the data of the disk.
  final String? encryptionType,

  /// An `encryption` block as defined below.
  final List<GetVolumeGroupEncryption>? encryptions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetVolumeGroupIdentity>? identities,
  final String? name,

  /// One or more `networkRule` blocks as defined below.
  final List<GetVolumeGroupNetworkRule>? networkRules,

  /// The type of the storage target.
  final String? protocolType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticSanId': ?elasticSanId,
      'encryptionType': ?encryptionType,
      'encryptions': ?switch (encryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVolumeGroupEncryption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVolumeGroupIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'networkRules': ?switch (networkRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVolumeGroupNetworkRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'protocolType': ?protocolType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticSanId: pulumi.decodeOptional(
        map['elasticSanId'],
        pulumi.decodeString,
      ),
      encryptionType: pulumi.decodeOptional(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      encryptions: pulumi.decodeOptional(
        map['encryptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetVolumeGroupEncryption.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetVolumeGroupIdentity.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkRules: pulumi.decodeOptional(
        map['networkRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetVolumeGroupNetworkRule.fromMap),
      ),
      protocolType: pulumi.decodeOptional(
        map['protocolType'],
        pulumi.decodeString,
      ),
    );
  }
}
