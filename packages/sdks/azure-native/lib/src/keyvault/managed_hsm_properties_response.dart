// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_hsmsecurity_domain_properties_response.dart';
import 'mhsmgeo_replicated_region_response.dart';
import 'mhsmnetwork_rule_set_response.dart';
import 'mhsmprivate_endpoint_connection_item_response.dart';

/// Properties of the managed HSM Pool
class ManagedHsmPropertiesResponse {
  /// Property specifying whether protection against purge is enabled for this managed HSM pool. Setting this property to true activates protection against purge for this managed HSM pool and its content - only the Managed HSM service may initiate a hard, irrecoverable deletion. Enabling this functionality is irreversible.
  final pulumi.Input<bool?>? enablePurgeProtection;

  /// Property to specify whether the 'soft delete' functionality is enabled for this managed HSM pool. Soft delete is enabled by default for all managed HSMs and is immutable.
  final pulumi.Input<bool?>? enableSoftDelete;

  /// The URI of the managed hsm pool for performing operations on keys.
  final pulumi.Input<String> hsmUri;

  /// Array of initial administrators object ids for this managed hsm pool.
  final pulumi.Input<List<String>?>? initialAdminObjectIds;

  /// Rules governing the accessibility of the key vault from specific network locations.
  final pulumi.Input<MHSMNetworkRuleSetResponse?>? networkAcls;

  /// List of private endpoint connections associated with the managed hsm pool.
  final pulumi.Input<List<MHSMPrivateEndpointConnectionItemResponse>>
  privateEndpointConnections;

  /// Provisioning state.
  final pulumi.Input<String> provisioningState;

  /// Control permission to the managed HSM from public networks.
  final pulumi.Input<String?>? publicNetworkAccess;

  /// List of all regions associated with the managed hsm pool.
  final pulumi.Input<List<MHSMGeoReplicatedRegionResponse>?>? regions;

  /// The scheduled purge date in UTC.
  final pulumi.Input<String> scheduledPurgeDate;

  /// Managed HSM security domain properties.
  final pulumi.Input<ManagedHSMSecurityDomainPropertiesResponse>
  securityDomainProperties;

  /// Soft deleted data retention days. When you delete an HSM or a key, it will remain recoverable for the configured retention period or for a default period of 90 days. It accepts values between 7 and 90.
  final pulumi.Input<int?>? softDeleteRetentionInDays;

  /// Resource Status Message.
  final pulumi.Input<String> statusMessage;

  /// The Azure Active Directory tenant ID that should be used for authenticating requests to the managed HSM pool.
  final pulumi.Input<String?>? tenantId;

  /// Creates a new [ManagedHsmPropertiesResponse].
  /// [enablePurgeProtection] Property specifying whether protection against purge is enabled for this managed HSM pool. Setting this property to true activates protection against purge for this managed HSM pool and its content - only the Managed HSM service may initiate a hard, irrecoverable deletion. Enabling this functionality is irreversible.
  /// [enableSoftDelete] Property to specify whether the 'soft delete' functionality is enabled for this managed HSM pool. Soft delete is enabled by default for all managed HSMs and is immutable.
  /// [hsmUri] The URI of the managed hsm pool for performing operations on keys.
  /// [initialAdminObjectIds] Array of initial administrators object ids for this managed hsm pool.
  /// [networkAcls] Rules governing the accessibility of the key vault from specific network locations.
  /// [privateEndpointConnections] List of private endpoint connections associated with the managed hsm pool.
  /// [provisioningState] Provisioning state.
  /// [publicNetworkAccess] Control permission to the managed HSM from public networks.
  /// [regions] List of all regions associated with the managed hsm pool.
  /// [scheduledPurgeDate] The scheduled purge date in UTC.
  /// [securityDomainProperties] Managed HSM security domain properties.
  /// [softDeleteRetentionInDays] Soft deleted data retention days. When you delete an HSM or a key, it will remain recoverable for the configured retention period or for a default period of 90 days. It accepts values between 7 and 90.
  /// [statusMessage] Resource Status Message.
  /// [tenantId] The Azure Active Directory tenant ID that should be used for authenticating requests to the managed HSM pool.
  new({
    pulumi.Input<bool?>? enablePurgeProtection,
    pulumi.Input<bool?>? enableSoftDelete,
    required this.hsmUri,
    this.initialAdminObjectIds,
    this.networkAcls,
    required this.privateEndpointConnections,
    required this.provisioningState,
    pulumi.Input<String?>? publicNetworkAccess,
    this.regions,
    required this.scheduledPurgeDate,
    required this.securityDomainProperties,
    pulumi.Input<int?>? softDeleteRetentionInDays,
    required this.statusMessage,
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
      'enablePurgeProtection': ?enablePurgeProtection,
      'enableSoftDelete': ?enableSoftDelete,
      'hsmUri': hsmUri,
      'initialAdminObjectIds': ?initialAdminObjectIds,
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            MHSMNetworkRuleSetResponse,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<MHSMPrivateEndpointConnectionItemResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  MHSMPrivateEndpointConnectionItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'regions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MHSMGeoReplicatedRegionResponse>,
            List<Map<String, dynamic>>
          >(
            regions,
            (value) =>
                pulumi.Input.encodeList<
                  MHSMGeoReplicatedRegionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scheduledPurgeDate': scheduledPurgeDate,
      'securityDomainProperties':
          pulumi.Input.mapInputValue<
            ManagedHSMSecurityDomainPropertiesResponse,
            Map<String, dynamic>
          >(securityDomainProperties, (value) => value.toMap()),
      'softDeleteRetentionInDays': ?softDeleteRetentionInDays,
      'statusMessage': statusMessage,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePurgeProtection: pulumi.decodeOptionalInput(
        map['enablePurgeProtection'],
        pulumi.decodeBool,
      ),
      enableSoftDelete: pulumi.decodeOptionalInput(
        map['enableSoftDelete'],
        pulumi.decodeBool,
      ),
      hsmUri: pulumi.decodeInput(map['hsmUri'], pulumi.decodeString),
      initialAdminObjectIds: pulumi.decodeOptionalInput(
        map['initialAdminObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        MHSMNetworkRuleSetResponse.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          MHSMPrivateEndpointConnectionItemResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeObjectList(
          value,
          MHSMGeoReplicatedRegionResponse.fromMap,
        ),
      ),
      scheduledPurgeDate: pulumi.decodeInput(
        map['scheduledPurgeDate'],
        pulumi.decodeString,
      ),
      securityDomainProperties: pulumi.decodeObjectInput(
        map['securityDomainProperties'],
        ManagedHSMSecurityDomainPropertiesResponse.fromMap,
      ),
      softDeleteRetentionInDays: pulumi.decodeOptionalInput(
        map['softDeleteRetentionInDays'],
        pulumi.decodeInt,
      ),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
