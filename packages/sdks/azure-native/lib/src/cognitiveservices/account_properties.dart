// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_properties.dart';
import 'encryption.dart';
import 'multi_region_settings.dart';
import 'network_injection.dart';
import 'network_rule_set.dart';
import 'rai_monitor_config.dart';
import 'user_owned_aml_workspace.dart';
import 'user_owned_storage.dart';

/// Properties of Cognitive Services account.
class const AccountProperties({
  /// Specifies whether this resource support project management as child resources, used as containers for access management, data isolation and cost in AI Foundry.
  final pulumi.Input<bool?>? allowProjectManagement,
  final pulumi.Input<List<String>?>? allowedFqdnList,

  /// The user owned AML account properties.
  final pulumi.Input<UserOwnedAmlWorkspace?>? amlWorkspace,

  /// The api properties for special APIs.
  final pulumi.Input<ApiProperties?>? apiProperties,

  /// Specifies the projects, by project name, that are associated with this resource.
  final pulumi.Input<List<String>?>? associatedProjects,

  /// Optional subdomain name used for token-based authentication.
  final pulumi.Input<String?>? customSubDomainName,

  /// Specifies the project, by project name, that is targeted when data plane endpoints are called without a project parameter.
  final pulumi.Input<String?>? defaultProject,
  final pulumi.Input<bool?>? disableLocalAuth,

  /// The flag to enable dynamic throttling.
  final pulumi.Input<bool?>? dynamicThrottlingEnabled,

  /// The encryption properties for this resource.
  final pulumi.Input<Encryption?>? encryption,

  /// The multiregion settings of Cognitive Services account.
  final pulumi.Input<MultiRegionSettings?>? locations,

  /// Resource migration token.
  final pulumi.Input<String?>? migrationToken,

  /// A collection of rules governing the accessibility from specific network locations.
  final pulumi.Input<NetworkRuleSet?>? networkAcls,
  final pulumi.Input<List<NetworkInjection>?>? networkInjections,

  /// Whether or not public endpoint access is allowed for this account.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// Cognitive Services Rai Monitor Config.
  final pulumi.Input<RaiMonitorConfig?>? raiMonitorConfig,
  final pulumi.Input<bool?>? restore,
  final pulumi.Input<bool?>? restrictOutboundNetworkAccess,

  /// The storage accounts for this resource.
  final pulumi.Input<List<UserOwnedStorage>?>? userOwnedStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowProjectManagement': ?allowProjectManagement,
      'allowedFqdnList': ?allowedFqdnList,
      'amlWorkspace':
          ?pulumi.Input.mapOptionalInputValue<
            UserOwnedAmlWorkspace,
            Map<String, dynamic>
          >(amlWorkspace, (value) => value.toMap()),
      'apiProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ApiProperties,
            Map<String, dynamic>
          >(apiProperties, (value) => value.toMap()),
      'associatedProjects': ?associatedProjects,
      'customSubDomainName': ?customSubDomainName,
      'defaultProject': ?defaultProject,
      'disableLocalAuth': ?disableLocalAuth,
      'dynamicThrottlingEnabled': ?dynamicThrottlingEnabled,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            MultiRegionSettings,
            Map<String, dynamic>
          >(locations, (value) => value.toMap()),
      'migrationToken': ?migrationToken,
      'networkAcls':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkRuleSet,
            Map<String, dynamic>
          >(networkAcls, (value) => value.toMap()),
      'networkInjections':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInjection>,
            List<Map<String, dynamic>>
          >(
            networkInjections,
            (value) =>
                pulumi.Input.encodeList<NetworkInjection, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'publicNetworkAccess': ?publicNetworkAccess,
      'raiMonitorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RaiMonitorConfig,
            Map<String, dynamic>
          >(raiMonitorConfig, (value) => value.toMap()),
      'restore': ?restore,
      'restrictOutboundNetworkAccess': ?restrictOutboundNetworkAccess,
      'userOwnedStorage':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserOwnedStorage>,
            List<Map<String, dynamic>>
          >(
            userOwnedStorage,
            (value) =>
                pulumi.Input.encodeList<UserOwnedStorage, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        UserOwnedAmlWorkspace.fromMap,
      ),
      apiProperties: pulumi.decodeOptionalObjectInput(
        map['apiProperties'],
        ApiProperties.fromMap,
      ),
      associatedProjects: pulumi.decodeOptionalInput(
        map['associatedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customSubDomainName: pulumi.decodeOptionalInput(
        map['customSubDomainName'],
        pulumi.decodeString,
      ),
      defaultProject: pulumi.decodeOptionalInput(
        map['defaultProject'],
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
        Encryption.fromMap,
      ),
      locations: pulumi.decodeOptionalObjectInput(
        map['locations'],
        MultiRegionSettings.fromMap,
      ),
      migrationToken: pulumi.decodeOptionalInput(
        map['migrationToken'],
        pulumi.decodeString,
      ),
      networkAcls: pulumi.decodeOptionalObjectInput(
        map['networkAcls'],
        NetworkRuleSet.fromMap,
      ),
      networkInjections: pulumi.decodeOptionalInput(
        map['networkInjections'],
        (value) => pulumi.decodeObjectList(value, NetworkInjection.fromMap),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      raiMonitorConfig: pulumi.decodeOptionalObjectInput(
        map['raiMonitorConfig'],
        RaiMonitorConfig.fromMap,
      ),
      restore: pulumi.decodeOptionalInput(map['restore'], pulumi.decodeBool),
      restrictOutboundNetworkAccess: pulumi.decodeOptionalInput(
        map['restrictOutboundNetworkAccess'],
        pulumi.decodeBool,
      ),
      userOwnedStorage: pulumi.decodeOptionalInput(
        map['userOwnedStorage'],
        (value) => pulumi.decodeObjectList(value, UserOwnedStorage.fromMap),
      ),
    );
  }
}
