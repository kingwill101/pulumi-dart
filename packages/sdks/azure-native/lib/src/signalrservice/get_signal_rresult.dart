// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'live_trace_configuration_response.dart';
import 'managed_identity_response.dart';
import 'private_endpoint_connection_response.dart';
import 'resource_log_configuration_response.dart';
import 'resource_sku_response.dart';
import 'serverless_settings_response.dart';
import 'serverless_upstream_settings_response.dart';
import 'shared_private_link_resource_response.dart';
import 'signal_rcors_settings_response.dart';
import 'signal_rfeature_response.dart';
import 'signal_rnetwork_acls_response.dart';
import 'signal_rtls_settings_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSignalR.
class GetSignalRResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Cross-Origin Resource Sharing (CORS) settings.
  final SignalRCorsSettingsResponse? cors;

  /// DisableLocalAuth
  /// Enable or disable aad auth
  /// When set as true, connection with AuthType=aad won't work.
  final bool? disableAadAuth;

  /// DisableLocalAuth
  /// Enable or disable local auth with AccessKey
  /// When set as true, connection with AccessKey=xxx won't work.
  final bool? disableLocalAuth;

  /// The publicly accessible IP of the resource.
  final String? externalIP;

  /// List of the featureFlags.
  ///
  /// FeatureFlags that are not included in the parameters for the update operation will not be modified.
  /// And the response will only include featureFlags that are explicitly set.
  /// When a featureFlag is not explicitly set, its globally default value will be used
  /// But keep in mind, the default value doesn't mean "false". It varies in terms of different FeatureFlags.
  final List<SignalRFeatureResponse>? features;

  /// FQDN of the service instance.
  final String? hostName;

  /// Deprecated.
  final String? hostNamePrefix;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// A class represent managed identities used for request and response
  final ManagedIdentityResponse? identity;

  /// The kind of the service
  final String? kind;

  /// Live trace configuration of a Microsoft.SignalRService resource.
  final LiveTraceConfigurationResponse? liveTraceConfiguration;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// Network ACLs for the resource
  final SignalRNetworkACLsResponse? networkACLs;

  /// Private endpoint connections to the resource.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// Enable or disable public network access. Default to "Enabled".
  /// When it's Enabled, network ACLs still apply.
  /// When it's Disabled, public network access is always disabled no matter what you set in network ACLs.
  final String? publicNetworkAccess;

  /// The publicly accessible port of the resource which is designed for browser/client side usage.
  final int? publicPort;

  /// Enable or disable the regional endpoint. Default to "Enabled".
  /// When it's Disabled, new connections will not be routed to this endpoint, however existing connections will not be affected.
  /// This property is replica specific. Disable the regional endpoint without replica is not allowed.
  final String? regionEndpointEnabled;

  /// Resource log configuration of a Microsoft.SignalRService resource.
  final ResourceLogConfigurationResponse? resourceLogConfiguration;

  /// Stop or start the resource.  Default to "False".
  /// When it's true, the data plane of the resource is shutdown.
  /// When it's false, the data plane of the resource is started.
  final String? resourceStopped;

  /// The publicly accessible port of the resource which is designed for customer server side usage.
  final int? serverPort;

  /// Serverless settings.
  final ServerlessSettingsResponse? serverless;

  /// The list of shared private link resources.
  final List<SharedPrivateLinkResourceResponse>? sharedPrivateLinkResources;

  /// The billing information of the resource.
  final ResourceSkuResponse? sku;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// TLS settings for the resource
  final SignalRTlsSettingsResponse? tls;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The settings for the Upstream when the service is in server-less mode.
  final ServerlessUpstreamSettingsResponse? upstream;

  /// Version of the resource. Probably you need the same or higher version of client SDKs.
  final String? version;

  /// Creates a new [GetSignalRResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [cors] Cross-Origin Resource Sharing (CORS) settings.
  /// [disableAadAuth] DisableLocalAuth
  /// [disableLocalAuth] DisableLocalAuth
  /// [externalIP] The publicly accessible IP of the resource.
  /// [features] List of the featureFlags.
  /// [hostName] FQDN of the service instance.
  /// [hostNamePrefix] Deprecated.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [identity] A class represent managed identities used for request and response
  /// [kind] The kind of the service
  /// [liveTraceConfiguration] Live trace configuration of a Microsoft.SignalRService resource.
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [networkACLs] Network ACLs for the resource
  /// [privateEndpointConnections] Private endpoint connections to the resource.
  /// [provisioningState] Provisioning state of the resource.
  /// [publicNetworkAccess] Enable or disable public network access. Default to "Enabled".
  /// [publicPort] The publicly accessible port of the resource which is designed for browser/client side usage.
  /// [regionEndpointEnabled] Enable or disable the regional endpoint. Default to "Enabled".
  /// [resourceLogConfiguration] Resource log configuration of a Microsoft.SignalRService resource.
  /// [resourceStopped] Stop or start the resource.  Default to "False".
  /// [serverPort] The publicly accessible port of the resource which is designed for customer server side usage.
  /// [serverless] Serverless settings.
  /// [sharedPrivateLinkResources] The list of shared private link resources.
  /// [sku] The billing information of the resource.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [tls] TLS settings for the resource
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [upstream] The settings for the Upstream when the service is in server-less mode.
  /// [version] Version of the resource. Probably you need the same or higher version of client SDKs.
  new({
    this.azureApiVersion,
    this.cors,
    bool? disableAadAuth,
    bool? disableLocalAuth,
    this.externalIP,
    this.features,
    this.hostName,
    this.hostNamePrefix,
    this.id,
    this.identity,
    this.kind,
    this.liveTraceConfiguration,
    this.location,
    this.name,
    this.networkACLs,
    this.privateEndpointConnections,
    this.provisioningState,
    String? publicNetworkAccess,
    this.publicPort,
    String? regionEndpointEnabled,
    this.resourceLogConfiguration,
    String? resourceStopped,
    this.serverPort,
    this.serverless,
    this.sharedPrivateLinkResources,
    this.sku,
    this.systemData,
    this.tags,
    this.tls,
    this.type,
    this.upstream,
    this.version,
  }) : disableAadAuth = disableAadAuth ?? false,
       disableLocalAuth = disableLocalAuth ?? false,
       publicNetworkAccess = publicNetworkAccess ?? 'Enabled',
       regionEndpointEnabled = regionEndpointEnabled ?? 'Enabled',
       resourceStopped = resourceStopped ?? 'false';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cors': ?cors?.toMap(),
      'disableAadAuth': ?disableAadAuth,
      'disableLocalAuth': ?disableLocalAuth,
      'externalIP': ?externalIP,
      'features': ?switch (features) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SignalRFeatureResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'hostName': ?hostName,
      'hostNamePrefix': ?hostNamePrefix,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'liveTraceConfiguration': ?liveTraceConfiguration?.toMap(),
      'location': ?location,
      'name': ?name,
      'networkACLs': ?networkACLs?.toMap(),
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
      'publicPort': ?publicPort,
      'regionEndpointEnabled': ?regionEndpointEnabled,
      'resourceLogConfiguration': ?resourceLogConfiguration?.toMap(),
      'resourceStopped': ?resourceStopped,
      'serverPort': ?serverPort,
      'serverless': ?serverless?.toMap(),
      'sharedPrivateLinkResources': ?switch (sharedPrivateLinkResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SharedPrivateLinkResourceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tls': ?tls?.toMap(),
      'type': ?type,
      'upstream': ?upstream?.toMap(),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeNullableObject(
        map['cors'],
        SignalRCorsSettingsResponse.fromMap,
      ),
      disableAadAuth: pulumi.decodeOptional(
        map['disableAadAuth'],
        pulumi.decodeBool,
      ),
      disableLocalAuth: pulumi.decodeOptional(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      externalIP: pulumi.decodeOptional(map['externalIP'], pulumi.decodeString),
      features: pulumi.decodeOptional(
        map['features'],
        (value) =>
            pulumi.decodeObjectList(value, SignalRFeatureResponse.fromMap),
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      hostNamePrefix: pulumi.decodeOptional(
        map['hostNamePrefix'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      liveTraceConfiguration: pulumi.decodeNullableObject(
        map['liveTraceConfiguration'],
        LiveTraceConfigurationResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkACLs: pulumi.decodeNullableObject(
        map['networkACLs'],
        SignalRNetworkACLsResponse.fromMap,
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
      publicPort: pulumi.decodeOptional(map['publicPort'], pulumi.decodeInt),
      regionEndpointEnabled: pulumi.decodeOptional(
        map['regionEndpointEnabled'],
        pulumi.decodeString,
      ),
      resourceLogConfiguration: pulumi.decodeNullableObject(
        map['resourceLogConfiguration'],
        ResourceLogConfigurationResponse.fromMap,
      ),
      resourceStopped: pulumi.decodeOptional(
        map['resourceStopped'],
        pulumi.decodeString,
      ),
      serverPort: pulumi.decodeOptional(map['serverPort'], pulumi.decodeInt),
      serverless: pulumi.decodeNullableObject(
        map['serverless'],
        ServerlessSettingsResponse.fromMap,
      ),
      sharedPrivateLinkResources: pulumi.decodeOptional(
        map['sharedPrivateLinkResources'],
        (value) => pulumi.decodeObjectList(
          value,
          SharedPrivateLinkResourceResponse.fromMap,
        ),
      ),
      sku: pulumi.decodeNullableObject(map['sku'], ResourceSkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tls: pulumi.decodeNullableObject(
        map['tls'],
        SignalRTlsSettingsResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      upstream: pulumi.decodeNullableObject(
        map['upstream'],
        ServerlessUpstreamSettingsResponse.fromMap,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
