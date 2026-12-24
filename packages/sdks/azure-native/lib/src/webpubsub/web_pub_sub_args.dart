// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'live_trace_configuration.dart';
import 'managed_identity.dart';
import 'resource_log_configuration.dart';
import 'resource_sku.dart';
import 'web_pub_sub_network_acls.dart';
import 'web_pub_sub_socket_iosettings.dart';
import 'web_pub_sub_tls_settings.dart';

/// {@template pulumi_webpubsub_web_pub_sub_args_doc}
/// The set of arguments for WebPubSub.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_web_pub_sub_args_doc}
class WebPubSubArgs {
  /// DisableLocalAuth
  /// Enable or disable aad auth
  /// When set as true, connection with AuthType=aad won't work.
  final pulumi.Input<bool?>? disableAadAuth;

  /// DisableLocalAuth
  /// Enable or disable local auth with AccessKey
  /// When set as true, connection with AccessKey=xxx won't work.
  final pulumi.Input<bool?>? disableLocalAuth;

  /// A class represent managed identities used for request and response
  final pulumi.Input<ManagedIdentity?>? identity;

  /// The kind of the service
  final pulumi.Input<dynamic>? kind;

  /// Live trace configuration of a Microsoft.SignalRService resource.
  final pulumi.Input<LiveTraceConfiguration?>? liveTraceConfiguration;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Network ACLs for the resource
  final pulumi.Input<WebPubSubNetworkACLs?>? networkACLs;

  /// Enable or disable public network access. Default to "Enabled".
  /// When it's Enabled, network ACLs still apply.
  /// When it's Disabled, public network access is always disabled no matter what you set in network ACLs.
  final pulumi.Input<String?>? publicNetworkAccess;

  /// Enable or disable the regional endpoint. Default to "Enabled".
  /// When it's Disabled, new connections will not be routed to this endpoint, however existing connections will not be affected.
  /// This property is replica specific. Disable the regional endpoint without replica is not allowed.
  final pulumi.Input<String?>? regionEndpointEnabled;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource log configuration of a Microsoft.SignalRService resource.
  final pulumi.Input<ResourceLogConfiguration?>? resourceLogConfiguration;

  /// The name of the resource.
  final pulumi.Input<String?>? resourceName;

  /// Stop or start the resource.  Default to "False".
  /// When it's true, the data plane of the resource is shutdown.
  /// When it's false, the data plane of the resource is started.
  final pulumi.Input<String?>? resourceStopped;

  /// The billing information of the resource.
  final pulumi.Input<ResourceSku?>? sku;

  /// SocketIO settings for the resource
  final pulumi.Input<WebPubSubSocketIOSettings?>? socketIO;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// TLS settings for the resource
  final pulumi.Input<WebPubSubTlsSettings?>? tls;

  /// Creates a new [WebPubSubArgs].
  /// [disableAadAuth] DisableLocalAuth
  /// [disableLocalAuth] DisableLocalAuth
  /// [identity] A class represent managed identities used for request and response
  /// [kind] The kind of the service
  /// [liveTraceConfiguration] Live trace configuration of a Microsoft.SignalRService resource.
  /// [location] The geo-location where the resource lives
  /// [networkACLs] Network ACLs for the resource
  /// [publicNetworkAccess] Enable or disable public network access. Default to "Enabled".
  /// [regionEndpointEnabled] Enable or disable the regional endpoint. Default to "Enabled".
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [resourceLogConfiguration] Resource log configuration of a Microsoft.SignalRService resource.
  /// [resourceName] The name of the resource.
  /// [resourceStopped] Stop or start the resource.  Default to "False".
  /// [sku] The billing information of the resource.
  /// [socketIO] SocketIO settings for the resource
  /// [tags] Resource tags.
  /// [tls] TLS settings for the resource
  new({
    pulumi.Input<bool?>? disableAadAuth,
    pulumi.Input<bool?>? disableLocalAuth,
    this.identity,
    this.kind,
    this.liveTraceConfiguration,
    this.location,
    this.networkACLs,
    pulumi.Input<String?>? publicNetworkAccess,
    pulumi.Input<String?>? regionEndpointEnabled,
    required this.resourceGroupName,
    this.resourceLogConfiguration,
    this.resourceName,
    pulumi.Input<String?>? resourceStopped,
    this.sku,
    this.socketIO,
    this.tags,
    this.tls,
  }) : disableAadAuth = disableAadAuth ?? pulumi.Input.fromValue(false),
       disableLocalAuth = disableLocalAuth ?? pulumi.Input.fromValue(false),
       publicNetworkAccess =
           publicNetworkAccess ?? pulumi.Input.fromValue('Enabled'),
       regionEndpointEnabled =
           regionEndpointEnabled ?? pulumi.Input.fromValue('Enabled'),
       resourceStopped = resourceStopped ?? pulumi.Input.fromValue('false');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableAadAuth': ?disableAadAuth,
      'disableLocalAuth': ?disableLocalAuth,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'liveTraceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LiveTraceConfiguration,
            Map<String, dynamic>
          >(liveTraceConfiguration, (value) => value.toMap()),
      'location': ?location,
      'networkACLs':
          ?pulumi.Input.mapOptionalInputValue<
            WebPubSubNetworkACLs,
            Map<String, dynamic>
          >(networkACLs, (value) => value.toMap()),
      'publicNetworkAccess': ?publicNetworkAccess,
      'regionEndpointEnabled': ?regionEndpointEnabled,
      'resourceGroupName': resourceGroupName,
      'resourceLogConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceLogConfiguration,
            Map<String, dynamic>
          >(resourceLogConfiguration, (value) => value.toMap()),
      'resourceName': ?resourceName,
      'resourceStopped': ?resourceStopped,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'socketIO':
          ?pulumi.Input.mapOptionalInputValue<
            WebPubSubSocketIOSettings,
            Map<String, dynamic>
          >(socketIO, (value) => value.toMap()),
      'tags': ?tags,
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            WebPubSubTlsSettings,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableAadAuth: pulumi.decodeOptionalInput(
        map['disableAadAuth'],
        pulumi.decodeBool,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      liveTraceConfiguration: pulumi.decodeOptionalObjectInput(
        map['liveTraceConfiguration'],
        LiveTraceConfiguration.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkACLs: pulumi.decodeOptionalObjectInput(
        map['networkACLs'],
        WebPubSubNetworkACLs.fromMap,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      regionEndpointEnabled: pulumi.decodeOptionalInput(
        map['regionEndpointEnabled'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceLogConfiguration: pulumi.decodeOptionalObjectInput(
        map['resourceLogConfiguration'],
        ResourceLogConfiguration.fromMap,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceStopped: pulumi.decodeOptionalInput(
        map['resourceStopped'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ResourceSku.fromMap),
      socketIO: pulumi.decodeOptionalObjectInput(
        map['socketIO'],
        WebPubSubSocketIOSettings.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        WebPubSubTlsSettings.fromMap,
      ),
    );
  }
}
