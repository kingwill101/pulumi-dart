// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_encryption.dart';
import 'registry_georeplication.dart';
import 'registry_identity.dart';
import 'registry_network_rule_set.dart';

/// Input properties used for looking up and filtering Registry resources.
class const RegistryState({
  /// Specifies whether the admin user is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? adminEnabled,

  /// The Password associated with the Container Registry Admin account - if the admin account is enabled.
  final pulumi.Input<String?>? adminPassword,

  /// The Username associated with the Container Registry Admin account - if the admin account is enabled.
  final pulumi.Input<String?>? adminUsername,

  /// Whether to allow anonymous (unauthenticated) pull access to this Container Registry. This is only supported on resources with the `Standard` or `Premium` SKU.
  final pulumi.Input<bool?>? anonymousPullEnabled,

  /// Whether to use Azure Resource Manager audience token for this Container Registry? Defaults to `true`.
  ///
  /// &gt; **Note:** `quarantinePolicyEnabled`, `retentionPolicyInDays`, `trustPolicyEnabled`, `exportPolicyEnabled` and `zoneRedundancyEnabled` are only supported on resources with the `Premium` SKU.
  final pulumi.Input<bool?>? azureadAuthenticationAsArmPolicyEnabled,

  /// Whether to enable dedicated data endpoints for this Container Registry? This is only supported on resources with the `Premium` SKU.
  final pulumi.Input<bool?>? dataEndpointEnabled,

  /// A set of data endpoint hostnames associated with the container registry if data endpoints are enabled.
  final pulumi.Input<List<String>?>? dataEndpointHostNames,

  /// An `encryption` block as documented below.
  final pulumi.Input<RegistryEncryption?>? encryption,

  /// Boolean value that indicates whether export policy is enabled. Defaults to `true`. In order to set it to `false`, make sure the `publicNetworkAccessEnabled` is also set to `false`.
  final pulumi.Input<bool?>? exportPolicyEnabled,

  /// One or more `georeplications` blocks as documented below.
  ///
  /// &gt; **Note:** The `georeplications` is only supported on new resources with the `Premium` SKU.
  ///
  /// &gt; **Note:** The `georeplications` list cannot contain the location where the Container Registry exists.
  ///
  /// &gt; **Note:** If more than one `georeplications` block is specified, they are expected to follow the alphabetic order on the `location` property.
  final pulumi.Input<List<RegistryGeoreplication>?>? georeplications,

  /// An `identity` block as defined below.
  final pulumi.Input<RegistryIdentity?>? identity,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The URL that can be used to log into the container registry.
  final pulumi.Input<String?>? loginServer,

  /// Specifies the name of the Container Registry. Only Alphanumeric characters allowed. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether to allow Container Registry Tasks to access a network-restricted Container Registry? Defaults to `false`.
  final pulumi.Input<bool?>? networkRuleBypassForTasksEnabled,

  /// Whether to allow trusted Azure services to access a network-restricted Container Registry? Possible values are `None` and `AzureServices`. Defaults to `AzureServices`.
  final pulumi.Input<String?>? networkRuleBypassOption,

  /// A `networkRuleSet` block as documented below.
  final pulumi.Input<RegistryNetworkRuleSet?>? networkRuleSet,

  /// Whether public network access is allowed for the container registry. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// Boolean value that indicates whether quarantine policy is enabled.
  final pulumi.Input<bool?>? quarantinePolicyEnabled,

  /// The name of the resource group in which to create the Container Registry. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The number of days to retain and untagged manifest after which it gets purged.
  final pulumi.Input<int?>? retentionPolicyInDays,

  /// The role assignment mode of this Container Registry. Possible values are `AbacRepositoryPermissions` and `LegacyRegistryPermissions`. Defaults to `LegacyRegistryPermissions`.
  final pulumi.Input<String?>? roleAssignmentMode,

  /// The SKU name of the container registry. Possible values are `Basic`, `Standard` and `Premium`.
  final pulumi.Input<String?>? sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Boolean value that indicated whether trust policy is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? trustPolicyEnabled,

  /// Whether zone redundancy is enabled for this Container Registry? Changing this forces a new resource to be created. Defaults to `false`.
  final pulumi.Input<bool?>? zoneRedundancyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminEnabled': ?adminEnabled,
      'adminPassword': ?adminPassword,
      'adminUsername': ?adminUsername,
      'anonymousPullEnabled': ?anonymousPullEnabled,
      'azureadAuthenticationAsArmPolicyEnabled':
          ?azureadAuthenticationAsArmPolicyEnabled,
      'dataEndpointEnabled': ?dataEndpointEnabled,
      'dataEndpointHostNames': ?dataEndpointHostNames,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'exportPolicyEnabled': ?exportPolicyEnabled,
      'georeplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryGeoreplication>,
            List<Map<String, dynamic>>
          >(
            georeplications,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryGeoreplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'loginServer': ?loginServer,
      'name': ?name,
      'networkRuleBypassForTasksEnabled': ?networkRuleBypassForTasksEnabled,
      'networkRuleBypassOption': ?networkRuleBypassOption,
      'networkRuleSet':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryNetworkRuleSet,
            Map<String, dynamic>
          >(networkRuleSet, (value) => value.toMap()),
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'quarantinePolicyEnabled': ?quarantinePolicyEnabled,
      'resourceGroupName': ?resourceGroupName,
      'retentionPolicyInDays': ?retentionPolicyInDays,
      'roleAssignmentMode': ?roleAssignmentMode,
      'sku': ?sku,
      'tags': ?tags,
      'trustPolicyEnabled': ?trustPolicyEnabled,
      'zoneRedundancyEnabled': ?zoneRedundancyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminEnabled: pulumi.decodeOptionalInput(
        map['adminEnabled'],
        pulumi.decodeBool,
      ),
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminUsername: pulumi.decodeOptionalInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      anonymousPullEnabled: pulumi.decodeOptionalInput(
        map['anonymousPullEnabled'],
        pulumi.decodeBool,
      ),
      azureadAuthenticationAsArmPolicyEnabled: pulumi.decodeOptionalInput(
        map['azureadAuthenticationAsArmPolicyEnabled'],
        pulumi.decodeBool,
      ),
      dataEndpointEnabled: pulumi.decodeOptionalInput(
        map['dataEndpointEnabled'],
        pulumi.decodeBool,
      ),
      dataEndpointHostNames: pulumi.decodeOptionalInput(
        map['dataEndpointHostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        RegistryEncryption.fromMap,
      ),
      exportPolicyEnabled: pulumi.decodeOptionalInput(
        map['exportPolicyEnabled'],
        pulumi.decodeBool,
      ),
      georeplications: pulumi.decodeOptionalInput(
        map['georeplications'],
        (value) =>
            pulumi.decodeObjectList(value, RegistryGeoreplication.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        RegistryIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      loginServer: pulumi.decodeOptionalInput(
        map['loginServer'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkRuleBypassForTasksEnabled: pulumi.decodeOptionalInput(
        map['networkRuleBypassForTasksEnabled'],
        pulumi.decodeBool,
      ),
      networkRuleBypassOption: pulumi.decodeOptionalInput(
        map['networkRuleBypassOption'],
        pulumi.decodeString,
      ),
      networkRuleSet: pulumi.decodeOptionalObjectInput(
        map['networkRuleSet'],
        RegistryNetworkRuleSet.fromMap,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      quarantinePolicyEnabled: pulumi.decodeOptionalInput(
        map['quarantinePolicyEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionPolicyInDays: pulumi.decodeOptionalInput(
        map['retentionPolicyInDays'],
        pulumi.decodeInt,
      ),
      roleAssignmentMode: pulumi.decodeOptionalInput(
        map['roleAssignmentMode'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustPolicyEnabled: pulumi.decodeOptionalInput(
        map['trustPolicyEnabled'],
        pulumi.decodeBool,
      ),
      zoneRedundancyEnabled: pulumi.decodeOptionalInput(
        map['zoneRedundancyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
