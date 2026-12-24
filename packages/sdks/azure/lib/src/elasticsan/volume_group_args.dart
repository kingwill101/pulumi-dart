// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_group_encryption.dart';
import 'volume_group_identity.dart';
import 'volume_group_network_rule.dart';

/// {@template pulumi_elasticsan_volume_group_volume_group_args_doc}
/// The set of arguments for VolumeGroup.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_volume_group_volume_group_args_doc}
class const VolumeGroupArgs({
  /// Specifies the Elastic SAN ID within which this Elastic SAN Volume Group should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> elasticSanId,

  /// An `encryption` block as defined below.
  ///
  /// &gt; **Note:** The `encryption` block can only be set when `encryptionType` is set to `EncryptionAtRestWithCustomerManagedKey`.
  final pulumi.Input<VolumeGroupEncryption?>? encryption,

  /// Specifies the type of the key used to encrypt the data of the disk. Possible values are `EncryptionAtRestWithCustomerManagedKey` and `EncryptionAtRestWithPlatformKey`. Defaults to `EncryptionAtRestWithPlatformKey`.
  final pulumi.Input<String?>? encryptionType,

  /// An `identity` block as defined below. Specifies the Managed Identity which should be assigned to this Elastic SAN Volume Group.
  final pulumi.Input<VolumeGroupIdentity?>? identity,

  /// Specifies the name of this Elastic SAN Volume Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `networkRule` blocks as defined below.
  final pulumi.Input<List<VolumeGroupNetworkRule>?>? networkRules,

  /// Specifies the type of the storage target. The only possible value is `Iscsi`. Defaults to `Iscsi`.
  final pulumi.Input<String?>? protocolType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticSanId': elasticSanId,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeGroupEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'encryptionType': ?encryptionType,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeGroupIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'name': ?name,
      'networkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeGroupNetworkRule>,
            List<Map<String, dynamic>>
          >(
            networkRules,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeGroupNetworkRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocolType': ?protocolType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticSanId: pulumi.decodeInput(
        map['elasticSanId'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        VolumeGroupEncryption.fromMap,
      ),
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        VolumeGroupIdentity.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkRules: pulumi.decodeOptionalInput(
        map['networkRules'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeGroupNetworkRule.fromMap),
      ),
      protocolType: pulumi.decodeOptionalInput(
        map['protocolType'],
        pulumi.decodeString,
      ),
    );
  }
}
