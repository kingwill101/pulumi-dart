// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_property_response.dart';
import 'identity_properties_response.dart';
import 'network_rule_set_response.dart';
import 'policies_response.dart';
import 'private_endpoint_connection_response.dart';
import 'sku_response.dart';
import 'status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRegistry.
class GetRegistryResult {
  /// The value that indicates whether the admin user is enabled.
  final bool? adminUserEnabled;

  /// Enables registry-wide pull from unauthenticated clients.
  final bool? anonymousPullEnabled;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The creation date of the container registry in ISO8601 format.
  final String? creationDate;

  /// Enable a single data endpoint per region for serving data.
  final bool? dataEndpointEnabled;

  /// List of host names that will serve data when dataEndpointEnabled is true.
  final List<String>? dataEndpointHostNames;

  /// The encryption settings of container registry.
  final EncryptionPropertyResponse? encryption;

  /// The resource ID.
  final String? id;

  /// The identity of the container registry.
  final IdentityPropertiesResponse? identity;

  /// The location of the resource. This cannot be changed after the resource is created.
  final String? location;

  /// The URL that can be used to log into the container registry.
  final String? loginServer;

  /// The name of the resource.
  final String? name;

  /// Whether to allow trusted Azure services to access a network restricted registry.
  final String? networkRuleBypassOptions;

  /// The network rule set for a container registry.
  final NetworkRuleSetResponse? networkRuleSet;

  /// The policies for a container registry.
  final PoliciesResponse? policies;

  /// List of private endpoint connections for a container registry.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// The provisioning state of the container registry at the time the operation was called.
  final String? provisioningState;

  /// Whether or not public network access is allowed for the container registry.
  final String? publicNetworkAccess;

  /// The SKU of the container registry.
  final SkuResponse? sku;

  /// The status of the container registry at the time the operation was called.
  final StatusResponse? status;

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData;

  /// The tags of the resource.
  final Map<String, String>? tags;

  /// The type of the resource.
  final String? type;

  /// Whether or not zone redundancy is enabled for this container registry
  final String? zoneRedundancy;

  /// Creates a new [GetRegistryResult].
  /// [adminUserEnabled] The value that indicates whether the admin user is enabled.
  /// [anonymousPullEnabled] Enables registry-wide pull from unauthenticated clients.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [creationDate] The creation date of the container registry in ISO8601 format.
  /// [dataEndpointEnabled] Enable a single data endpoint per region for serving data.
  /// [dataEndpointHostNames] List of host names that will serve data when dataEndpointEnabled is true.
  /// [encryption] The encryption settings of container registry.
  /// [id] The resource ID.
  /// [identity] The identity of the container registry.
  /// [location] The location of the resource. This cannot be changed after the resource is created.
  /// [loginServer] The URL that can be used to log into the container registry.
  /// [name] The name of the resource.
  /// [networkRuleBypassOptions] Whether to allow trusted Azure services to access a network restricted registry.
  /// [networkRuleSet] The network rule set for a container registry.
  /// [policies] The policies for a container registry.
  /// [privateEndpointConnections] List of private endpoint connections for a container registry.
  /// [provisioningState] The provisioning state of the container registry at the time the operation was called.
  /// [publicNetworkAccess] Whether or not public network access is allowed for the container registry.
  /// [sku] The SKU of the container registry.
  /// [status] The status of the container registry at the time the operation was called.
  /// [systemData] Metadata pertaining to creation and last modification of the resource.
  /// [tags] The tags of the resource.
  /// [type] The type of the resource.
  /// [zoneRedundancy] Whether or not zone redundancy is enabled for this container registry
  new({
    bool? adminUserEnabled,
    bool? anonymousPullEnabled,
    this.azureApiVersion,
    this.creationDate,
    this.dataEndpointEnabled,
    this.dataEndpointHostNames,
    this.encryption,
    this.id,
    this.identity,
    this.location,
    this.loginServer,
    this.name,
    String? networkRuleBypassOptions,
    this.networkRuleSet,
    this.policies,
    this.privateEndpointConnections,
    this.provisioningState,
    String? publicNetworkAccess,
    this.sku,
    this.status,
    this.systemData,
    this.tags,
    this.type,
    String? zoneRedundancy,
  }) : adminUserEnabled = adminUserEnabled ?? false,
       anonymousPullEnabled = anonymousPullEnabled ?? false,
       networkRuleBypassOptions = networkRuleBypassOptions ?? 'AzureServices',
       publicNetworkAccess = publicNetworkAccess ?? 'Enabled',
       zoneRedundancy = zoneRedundancy ?? 'Disabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUserEnabled': ?adminUserEnabled,
      'anonymousPullEnabled': ?anonymousPullEnabled,
      'azureApiVersion': ?azureApiVersion,
      'creationDate': ?creationDate,
      'dataEndpointEnabled': ?dataEndpointEnabled,
      'dataEndpointHostNames': ?dataEndpointHostNames,
      'encryption': ?encryption?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'loginServer': ?loginServer,
      'name': ?name,
      'networkRuleBypassOptions': ?networkRuleBypassOptions,
      'networkRuleSet': ?networkRuleSet?.toMap(),
      'policies': ?policies?.toMap(),
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'sku': ?sku?.toMap(),
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zoneRedundancy': ?zoneRedundancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUserEnabled: pulumi.decodeOptional(
        map['adminUserEnabled'],
        pulumi.decodeBool,
      ),
      anonymousPullEnabled: pulumi.decodeOptional(
        map['anonymousPullEnabled'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      dataEndpointEnabled: pulumi.decodeOptional(
        map['dataEndpointEnabled'],
        pulumi.decodeBool,
      ),
      dataEndpointHostNames: pulumi.decodeOptional(
        map['dataEndpointHostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionPropertyResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityPropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      loginServer: pulumi.decodeOptional(
        map['loginServer'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkRuleBypassOptions: pulumi.decodeOptional(
        map['networkRuleBypassOptions'],
        pulumi.decodeString,
      ),
      networkRuleSet: pulumi.decodeNullableObject(
        map['networkRuleSet'],
        NetworkRuleSetResponse.fromMap,
      ),
      policies: pulumi.decodeNullableObject(
        map['policies'],
        PoliciesResponse.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      status: pulumi.decodeNullableObject(
        map['status'],
        StatusResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneRedundancy: pulumi.decodeOptional(
        map['zoneRedundancy'],
        pulumi.decodeString,
      ),
    );
  }
}
