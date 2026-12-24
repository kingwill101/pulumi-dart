// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'abuse_penalty_response.dart';
import 'api_properties_response.dart';
import 'call_rate_limit_response.dart';
import 'commitment_plan_association_response.dart';
import 'encryption_response.dart';
import 'multi_region_settings_response.dart';
import 'network_injection_response.dart';
import 'network_rule_set_response.dart';
import 'private_endpoint_connection_response.dart';
import 'quota_limit_response.dart';
import 'rai_monitor_config_response.dart';
import 'sku_capability_response.dart';
import 'sku_change_info_response.dart';
import 'user_owned_aml_workspace_response.dart';
import 'user_owned_storage_response.dart';

/// Properties of Cognitive Services account.
class const AccountPropertiesResponse({
  /// The abuse penalty.
  required final pulumi.Input<AbusePenaltyResponse> abusePenalty,

  /// Specifies whether this resource support project management as child resources, used as containers for access management, data isolation and cost in AI Foundry.
  final pulumi.Input<bool?>? allowProjectManagement,
  final pulumi.Input<List<String>?>? allowedFqdnList,

  /// The user owned AML account properties.
  final pulumi.Input<UserOwnedAmlWorkspaceResponse?>? amlWorkspace,

  /// The api properties for special APIs.
  final pulumi.Input<ApiPropertiesResponse?>? apiProperties,

  /// Specifies the projects, by project name, that are associated with this resource.
  final pulumi.Input<List<String>?>? associatedProjects,

  /// The call rate limit Cognitive Services account.
  required final pulumi.Input<CallRateLimitResponse> callRateLimit,

  /// Gets the capabilities of the cognitive services account. Each item indicates the capability of a specific feature. The values are read-only and for reference only.
  required final pulumi.Input<List<SkuCapabilityResponse>> capabilities,

  /// The commitment plan associations of Cognitive Services account.
  required final pulumi.Input<List<CommitmentPlanAssociationResponse>>
  commitmentPlanAssociations,

  /// Optional subdomain name used for token-based authentication.
  final pulumi.Input<String?>? customSubDomainName,

  /// Gets the date of cognitive services account creation.
  required final pulumi.Input<String> dateCreated,

  /// Specifies the project, by project name, that is targeted when data plane endpoints are called without a project parameter.
  final pulumi.Input<String?>? defaultProject,

  /// The deletion date, only available for deleted account.
  required final pulumi.Input<String> deletionDate,
  final pulumi.Input<bool?>? disableLocalAuth,

  /// The flag to enable dynamic throttling.
  final pulumi.Input<bool?>? dynamicThrottlingEnabled,

  /// The encryption properties for this resource.
  final pulumi.Input<EncryptionResponse?>? encryption,

  /// Endpoint of the created account.
  required final pulumi.Input<String> endpoint,
  required final pulumi.Input<Map<String, String>> endpoints,

  /// The internal identifier (deprecated, do not use this property).
  required final pulumi.Input<String> internalId,

  /// If the resource is migrated from an existing key.
  required final pulumi.Input<bool> isMigrated,

  /// The multiregion settings of Cognitive Services account.
  final pulumi.Input<MultiRegionSettingsResponse?>? locations,

  /// Resource migration token.
  final pulumi.Input<String?>? migrationToken,

  /// A collection of rules governing the accessibility from specific network locations.
  final pulumi.Input<NetworkRuleSetResponse?>? networkAcls,
  final pulumi.Input<List<NetworkInjectionResponse>?>? networkInjections,

  /// The private endpoint connection associated with the Cognitive Services account.
  required final pulumi.Input<List<PrivateEndpointConnectionResponse>>
  privateEndpointConnections,

  /// Gets the status of the cognitive services account at the time the operation was called.
  required final pulumi.Input<String> provisioningState,

  /// Whether or not public endpoint access is allowed for this account.
  final pulumi.Input<String?>? publicNetworkAccess,
  required final pulumi.Input<QuotaLimitResponse> quotaLimit,

  /// Cognitive Services Rai Monitor Config.
  final pulumi.Input<RaiMonitorConfigResponse?>? raiMonitorConfig,
  final pulumi.Input<bool?>? restrictOutboundNetworkAccess,

  /// The scheduled purge date, only available for deleted account.
  required final pulumi.Input<String> scheduledPurgeDate,

  /// Sku change info of account.
  required final pulumi.Input<SkuChangeInfoResponse> skuChangeInfo,

  /// The storage accounts for this resource.
  final pulumi.Input<List<UserOwnedStorageResponse>?>? userOwnedStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abusePenalty':
          pulumi.Input.mapInputValue<
            AbusePenaltyResponse,
            Map<String, dynamic>
          >(abusePenalty, (value) => value.toMap()),
      'allowProjectManagement': ?allowProjectManagement,
      'allowedFqdnList': ?allowedFqdnList,
      'amlWorkspace':
          ?pulumi.Input.mapOptionalInputValue<
            UserOwnedAmlWorkspaceResponse,
            Map<String, dynamic>
          >(amlWorkspace, (value) => value.toMap()),
      'apiProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ApiPropertiesResponse,
            Map<String, dynamic>
          >(apiProperties, (value) => value.toMap()),
      'associatedProjects': ?associatedProjects,
      'callRateLimit':
          pulumi.Input.mapInputValue<
            CallRateLimitResponse,
            Map<String, dynamic>
          >(callRateLimit, (value) => value.toMap()),
      'capabilities':
          pulumi.Input.mapInputValue<
            List<SkuCapabilityResponse>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<
                  SkuCapabilityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'commitmentPlanAssociations':
          pulumi.Input.mapInputValue<
            List<CommitmentPlanAssociationResponse>,
            List<Map<String, dynamic>>
          >(
            commitmentPlanAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  CommitmentPlanAssociationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customSubDomainName': ?customSubDomainName,
      'dateCreated': dateCreated,
      'defaultProject': ?defaultProject,
      'deletionDate': deletionDate,
      'disableLocalAuth': ?disableLocalAuth,
      'dynamicThrottlingEnabled': ?dynamicThrottlingEnabled,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionResponse,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'endpoint': endpoint,
      'endpoints': endpoints,
      'internalId': internalId,
      'isMigrated': isMigrated,
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            MultiRegionSettingsResponse,
            Map<String, dynamic>
          >(locations, (value) => value.toMap()),
      'migrationToken': ?migrationToken,
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkRuleSetResponse,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'networkInjections':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInjectionResponse>,
            List<Map<String, dynamic>>
          >(
            networkInjections,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInjectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'quotaLimit':
          pulumi.Input.mapInputValue<QuotaLimitResponse, Map<String, dynamic>>(
            quotaLimit,
            (value) => value.toMap(),
          ),
      'raiMonitorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RaiMonitorConfigResponse,
            Map<String, dynamic>
          >(raiMonitorConfig, (value) => value.toMap()),
      'restrictOutboundNetworkAccess': ?restrictOutboundNetworkAccess,
      'scheduledPurgeDate': scheduledPurgeDate,
      'skuChangeInfo':
          pulumi.Input.mapInputValue<
            SkuChangeInfoResponse,
            Map<String, dynamic>
          >(skuChangeInfo, (value) => value.toMap()),
      'userOwnedStorage':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserOwnedStorageResponse>,
            List<Map<String, dynamic>>
          >(
            userOwnedStorage,
            (value) =>
                pulumi.Input.encodeList<
                  UserOwnedStorageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abusePenalty: pulumi.decodeObjectInput(
        map['abusePenalty'],
        AbusePenaltyResponse.fromMap,
      ),
      allowProjectManagement: pulumi.decodeOptionalInput(
        map['allowProjectManagement'],
        pulumi.decodeBool,
      ),
      allowedFqdnList: pulumi.decodeOptionalInput(
        map['allowedFqdnList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      amlWorkspace: pulumi.decodeOptionalObjectInput(
        map['amlWorkspace'],
        UserOwnedAmlWorkspaceResponse.fromMap,
      ),
      apiProperties: pulumi.decodeOptionalObjectInput(
        map['apiProperties'],
        ApiPropertiesResponse.fromMap,
      ),
      associatedProjects: pulumi.decodeOptionalInput(
        map['associatedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      callRateLimit: pulumi.decodeObjectInput(
        map['callRateLimit'],
        CallRateLimitResponse.fromMap,
      ),
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) =>
            pulumi.decodeObjectList(value, SkuCapabilityResponse.fromMap),
      ),
      commitmentPlanAssociations: pulumi.decodeInput(
        map['commitmentPlanAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          CommitmentPlanAssociationResponse.fromMap,
        ),
      ),
      customSubDomainName: pulumi.decodeOptionalInput(
        map['customSubDomainName'],
        pulumi.decodeString,
      ),
      dateCreated: pulumi.decodeInput(map['dateCreated'], pulumi.decodeString),
      defaultProject: pulumi.decodeOptionalInput(
        map['defaultProject'],
        pulumi.decodeString,
      ),
      deletionDate: pulumi.decodeInput(
        map['deletionDate'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      dynamicThrottlingEnabled: pulumi.decodeOptionalInput(
        map['dynamicThrottlingEnabled'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      internalId: pulumi.decodeInput(map['internalId'], pulumi.decodeString),
      isMigrated: pulumi.decodeInput(map['isMigrated'], pulumi.decodeBool),
      locations: pulumi.decodeOptionalObjectInput(
        map['locations'],
        MultiRegionSettingsResponse.fromMap,
      ),
      migrationToken: pulumi.decodeOptionalInput(
        map['migrationToken'],
        pulumi.decodeString,
      ),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        NetworkRuleSetResponse.fromMap,
      ),
      networkInjections: pulumi.decodeOptionalInput(
        map['networkInjections'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInjectionResponse.fromMap),
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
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
      quotaLimit: pulumi.decodeObjectInput(
        map['quotaLimit'],
        QuotaLimitResponse.fromMap,
      ),
      raiMonitorConfig: pulumi.decodeOptionalObjectInput(
        map['raiMonitorConfig'],
        RaiMonitorConfigResponse.fromMap,
      ),
      restrictOutboundNetworkAccess: pulumi.decodeOptionalInput(
        map['restrictOutboundNetworkAccess'],
        pulumi.decodeBool,
      ),
      scheduledPurgeDate: pulumi.decodeInput(
        map['scheduledPurgeDate'],
        pulumi.decodeString,
      ),
      skuChangeInfo: pulumi.decodeObjectInput(
        map['skuChangeInfo'],
        SkuChangeInfoResponse.fromMap,
      ),
      userOwnedStorage: pulumi.decodeOptionalInput(
        map['userOwnedStorage'],
        (value) =>
            pulumi.decodeObjectList(value, UserOwnedStorageResponse.fromMap),
      ),
    );
  }
}
