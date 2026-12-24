// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_mode.dart';
import 'mhsmgeo_replicated_region.dart';
import 'mhsmnetwork_rule_set.dart';

/// Properties of the managed HSM Pool
class ManagedHsmProperties {
  /// The create mode to indicate whether the resource is being created or is being recovered from a deleted resource.
  final pulumi.Input<CreateMode?>? createMode;

  /// Property specifying whether protection against purge is enabled for this managed HSM pool. Setting this property to true activates protection against purge for this managed HSM pool and its content - only the Managed HSM service may initiate a hard, irrecoverable deletion. Enabling this functionality is irreversible.
  final pulumi.Input<bool?>? enablePurgeProtection;

  /// Property to specify whether the 'soft delete' functionality is enabled for this managed HSM pool. Soft delete is enabled by default for all managed HSMs and is immutable.
  final pulumi.Input<bool?>? enableSoftDelete;

  /// Array of initial administrators object ids for this managed hsm pool.
  final pulumi.Input<List<String>?>? initialAdminObjectIds;

  /// Rules governing the accessibility of the key vault from specific network locations.
  final pulumi.Input<MHSMNetworkRuleSet?>? networkAcls;

  /// Control permission to the managed HSM from public networks.
  final pulumi.Input<dynamic>? publicNetworkAccess;

  /// List of all regions associated with the managed hsm pool.
  final pulumi.Input<List<MHSMGeoReplicatedRegion>?>? regions;

  /// Soft deleted data retention days. When you delete an HSM or a key, it will remain recoverable for the configured retention period or for a default period of 90 days. It accepts values between 7 and 90.
  final pulumi.Input<int?>? softDeleteRetentionInDays;

  /// The Azure Active Directory tenant ID that should be used for authenticating requests to the managed HSM pool.
  final pulumi.Input<String?>? tenantId;

  /// Creates a new [ManagedHsmProperties].
  /// [createMode] The create mode to indicate whether the resource is being created or is being recovered from a deleted resource.
  /// [enablePurgeProtection] Property specifying whether protection against purge is enabled for this managed HSM pool. Setting this property to true activates protection against purge for this managed HSM pool and its content - only the Managed HSM service may initiate a hard, irrecoverable deletion. Enabling this functionality is irreversible.
  /// [enableSoftDelete] Property to specify whether the 'soft delete' functionality is enabled for this managed HSM pool. Soft delete is enabled by default for all managed HSMs and is immutable.
  /// [initialAdminObjectIds] Array of initial administrators object ids for this managed hsm pool.
  /// [networkAcls] Rules governing the accessibility of the key vault from specific network locations.
  /// [publicNetworkAccess] Control permission to the managed HSM from public networks.
  /// [regions] List of all regions associated with the managed hsm pool.
  /// [softDeleteRetentionInDays] Soft deleted data retention days. When you delete an HSM or a key, it will remain recoverable for the configured retention period or for a default period of 90 days. It accepts values between 7 and 90.
  /// [tenantId] The Azure Active Directory tenant ID that should be used for authenticating requests to the managed HSM pool.
  new({
    this.createMode,
    pulumi.Input<bool?>? enablePurgeProtection,
    pulumi.Input<bool?>? enableSoftDelete,
    this.initialAdminObjectIds,
    this.networkAcls,
    pulumi.Input<dynamic>? publicNetworkAccess,
    this.regions,
    pulumi.Input<int?>? softDeleteRetentionInDays,
    this.tenantId,
  }) : enablePurgeProtection =
           enablePurgeProtection ?? pulumi.Input.fromValue(true),
       enableSoftDelete = enableSoftDelete ?? pulumi.Input.fromValue(true),
       publicNetworkAccess =
           publicNetworkAccess ?? pulumi.Input.fromValue('Enabled'),
       softDeleteRetentionInDays =
           softDeleteRetentionInDays ?? pulumi.Input.fromValue(90);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createMode': ?pulumi.Input.mapOptionalInputValue<CreateMode, String>(
        createMode,
        (value) => value.wireValue,
      ),
      'enablePurgeProtection': ?enablePurgeProtection,
      'enableSoftDelete': ?enableSoftDelete,
      'initialAdminObjectIds': ?initialAdminObjectIds,
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            MHSMNetworkRuleSet,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'publicNetworkAccess': ?publicNetworkAccess,
      'regions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MHSMGeoReplicatedRegion>,
            List<Map<String, dynamic>>
          >(
            regions,
            (value) =>
                pulumi.Input.encodeList<
                  MHSMGeoReplicatedRegion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'softDeleteRetentionInDays': ?softDeleteRetentionInDays,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createMode: pulumi.decodeEnumOptionalInput(
        map['createMode'],
        CreateMode.fromValue,
      ),
      enablePurgeProtection: pulumi.decodeOptionalInput(
        map['enablePurgeProtection'],
        pulumi.decodeBool,
      ),
      enableSoftDelete: pulumi.decodeOptionalInput(
        map['enableSoftDelete'],
        pulumi.decodeBool,
      ),
      initialAdminObjectIds: pulumi.decodeOptionalInput(
        map['initialAdminObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        MHSMNetworkRuleSet.fromMap,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) =>
            pulumi.decodeObjectList(value, MHSMGeoReplicatedRegion.fromMap),
      ),
      softDeleteRetentionInDays: pulumi.decodeOptionalInput(
        map['softDeleteRetentionInDays'],
        pulumi.decodeInt,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
