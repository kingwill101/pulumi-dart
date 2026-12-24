// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_properties.dart';
import 'identity.dart';
import 'network_rule_set.dart';

/// {@template pulumi_elasticsan_volume_group_args_doc}
/// The set of arguments for VolumeGroup.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_volume_group_args_doc}
class const VolumeGroupArgs({
  /// The name of the ElasticSan.
  required final pulumi.Input<String> elasticSanName,

  /// Type of encryption
  final pulumi.Input<dynamic>? encryption,

  /// Encryption Properties describing Key Vault and Identity information
  final pulumi.Input<EncryptionProperties?>? encryptionProperties,

  /// A boolean indicating whether or not Data Integrity Check is enabled
  final pulumi.Input<bool?>? enforceDataIntegrityCheckForIscsi,

  /// The identity of the resource.
  final pulumi.Input<Identity?>? identity,

  /// A collection of rules governing the accessibility from specific network locations.
  final pulumi.Input<NetworkRuleSet?>? networkAcls,

  /// Type of storage target
  final pulumi.Input<dynamic>? protocolType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VolumeGroup.
  final pulumi.Input<String?>? volumeGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticSanName': elasticSanName,
      'encryption': ?encryption,
      'encryptionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionProperties,
            Map<String, dynamic>
          >(encryptionProperties, (value) => value.toMap()),
      'enforceDataIntegrityCheckForIscsi': ?enforceDataIntegrityCheckForIscsi,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkRuleSet,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'protocolType': ?protocolType,
      'resourceGroupName': resourceGroupName,
      'volumeGroupName': ?volumeGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticSanName: pulumi.decodeInput(
        map['elasticSanName'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalInput(
        map['encryption'],
        (value) => value,
      ),
      encryptionProperties: pulumi.decodeOptionalObjectInput(
        map['encryptionProperties'],
        EncryptionProperties.fromMap,
      ),
      enforceDataIntegrityCheckForIscsi: pulumi.decodeOptionalInput(
        map['enforceDataIntegrityCheckForIscsi'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        NetworkRuleSet.fromMap,
      ),
      protocolType: pulumi.decodeOptionalInput(
        map['protocolType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumeGroupName: pulumi.decodeOptionalInput(
        map['volumeGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
