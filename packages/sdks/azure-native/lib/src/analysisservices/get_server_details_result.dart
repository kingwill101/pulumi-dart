// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_details_response.dart';
import 'ipv4_firewall_settings_response.dart';
import 'resource_sku_response.dart';
import 'server_administrators_response.dart';

/// Result data returned by getServerDetails.
class GetServerDetailsResult {
  /// A collection of AS server administrators
  final ServerAdministratorsResponse? asAdministrators;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The SAS container URI to the backup container.
  final String? backupBlobContainerUri;

  /// The gateway details configured for the AS server.
  final GatewayDetailsResponse? gatewayDetails;

  /// An identifier that represents the Analysis Services resource.
  final String? id;

  /// The firewall settings for the AS server.
  final IPv4FirewallSettingsResponse? ipV4FirewallSettings;

  /// Location of the Analysis Services resource.
  final String? location;

  /// The managed mode of the server (0 = not managed, 1 = managed).
  final int? managedMode;

  /// The name of the Analysis Services resource.
  final String? name;

  /// The current deployment state of Analysis Services resource. The provisioningState is to indicate states for resource provisioning.
  final String? provisioningState;

  /// How the read-write server's participation in the query pool is controlled.&lt;br/&gt;It can have the following values: &lt;ul&gt;&lt;li&gt;readOnly - indicates that the read-write server is intended not to participate in query operations&lt;/li&gt;&lt;li&gt;all - indicates that the read-write server can participate in query operations&lt;/li&gt;&lt;/ul&gt;Specifying readOnly when capacity is 1 results in error.
  final String? querypoolConnectionMode;

  /// The full name of the Analysis Services resource.
  final String? serverFullName;

  /// The server monitor mode for AS server
  final int? serverMonitorMode;

  /// The SKU of the Analysis Services resource.
  final ResourceSkuResponse? sku;

  /// The current state of Analysis Services resource. The state is to indicate more states outside of resource provisioning.
  final String? state;

  /// Key-value pairs of additional resource provisioning properties.
  final Map<String, String>? tags;

  /// The type of the Analysis Services resource.
  final String? type;

  /// Creates a new [GetServerDetailsResult].
  /// [asAdministrators] A collection of AS server administrators
  /// [azureApiVersion] The Azure API version of the resource.
  /// [backupBlobContainerUri] The SAS container URI to the backup container.
  /// [gatewayDetails] The gateway details configured for the AS server.
  /// [id] An identifier that represents the Analysis Services resource.
  /// [ipV4FirewallSettings] The firewall settings for the AS server.
  /// [location] Location of the Analysis Services resource.
  /// [managedMode] The managed mode of the server (0 = not managed, 1 = managed).
  /// [name] The name of the Analysis Services resource.
  /// [provisioningState] The current deployment state of Analysis Services resource. The provisioningState is to indicate states for resource provisioning.
  /// [querypoolConnectionMode] How the read-write server's participation in the query pool is controlled.&lt;br/&gt;It can have the following values: &lt;ul&gt;&lt;li&gt;readOnly - indicates that the read-write server is intended not to participate in query operations&lt;/li&gt;&lt;li&gt;all - indicates that the read-write server can participate in query operations&lt;/li&gt;&lt;/ul&gt;Specifying readOnly when capacity is 1 results in error.
  /// [serverFullName] The full name of the Analysis Services resource.
  /// [serverMonitorMode] The server monitor mode for AS server
  /// [sku] The SKU of the Analysis Services resource.
  /// [state] The current state of Analysis Services resource. The state is to indicate more states outside of resource provisioning.
  /// [tags] Key-value pairs of additional resource provisioning properties.
  /// [type] The type of the Analysis Services resource.
  new({
    this.asAdministrators,
    this.azureApiVersion,
    this.backupBlobContainerUri,
    this.gatewayDetails,
    this.id,
    this.ipV4FirewallSettings,
    this.location,
    int? managedMode,
    this.name,
    this.provisioningState,
    String? querypoolConnectionMode,
    this.serverFullName,
    int? serverMonitorMode,
    this.sku,
    this.state,
    this.tags,
    this.type,
  }) : managedMode = managedMode ?? 1,
       querypoolConnectionMode = querypoolConnectionMode ?? 'All',
       serverMonitorMode = serverMonitorMode ?? 1;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asAdministrators': ?asAdministrators?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'backupBlobContainerUri': ?backupBlobContainerUri,
      'gatewayDetails': ?gatewayDetails?.toMap(),
      'id': ?id,
      'ipV4FirewallSettings': ?ipV4FirewallSettings?.toMap(),
      'location': ?location,
      'managedMode': ?managedMode,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'querypoolConnectionMode': ?querypoolConnectionMode,
      'serverFullName': ?serverFullName,
      'serverMonitorMode': ?serverMonitorMode,
      'sku': ?sku?.toMap(),
      'state': ?state,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asAdministrators: pulumi.decodeNullableObject(
        map['asAdministrators'],
        ServerAdministratorsResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backupBlobContainerUri: pulumi.decodeOptional(
        map['backupBlobContainerUri'],
        pulumi.decodeString,
      ),
      gatewayDetails: pulumi.decodeNullableObject(
        map['gatewayDetails'],
        GatewayDetailsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipV4FirewallSettings: pulumi.decodeNullableObject(
        map['ipV4FirewallSettings'],
        IPv4FirewallSettingsResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedMode: pulumi.decodeOptional(map['managedMode'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      querypoolConnectionMode: pulumi.decodeOptional(
        map['querypoolConnectionMode'],
        pulumi.decodeString,
      ),
      serverFullName: pulumi.decodeOptional(
        map['serverFullName'],
        pulumi.decodeString,
      ),
      serverMonitorMode: pulumi.decodeOptional(
        map['serverMonitorMode'],
        pulumi.decodeInt,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], ResourceSkuResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
