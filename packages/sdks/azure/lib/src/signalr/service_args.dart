// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_cor.dart';
import 'service_identity.dart';
import 'service_live_trace.dart';
import 'service_sku.dart';
import 'service_upstream_endpoint.dart';

/// {@template pulumi_signalr_service_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_signalr_service_service_args_doc}
class const ServiceArgs({
  /// Whether to enable AAD auth? Defaults to `true`.
  final pulumi.Input<bool?>? aadAuthEnabled,

  /// Specifies if Connectivity Logs are enabled or not. Defaults to `false`.
  final pulumi.Input<bool?>? connectivityLogsEnabled,

  /// A `cors` block as documented below.
  final pulumi.Input<List<ServiceCor>?>? cors,

  /// Specifies if Http Request Logs are enabled or not. Defaults to `false`.
  final pulumi.Input<bool?>? httpRequestLogsEnabled,

  /// An `identity` block as defined below.
  final pulumi.Input<ServiceIdentity?>? identity,

  /// A `liveTrace` block as defined below.
  final pulumi.Input<ServiceLiveTrace?>? liveTrace,
  final pulumi.Input<bool?>? liveTraceEnabled,

  /// Whether to enable local auth? Defaults to `true`.
  final pulumi.Input<bool?>? localAuthEnabled,

  /// Specifies the supported Azure location where the SignalR service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies if Messaging Logs are enabled or not. Defaults to `false`.
  final pulumi.Input<bool?>? messagingLogsEnabled,

  /// The name of the SignalR service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether to enable public network access? Defaults to `true`.
  ///
  /// &gt; **Note:** `publicNetworkAccessEnabled` cannot be set to `false` in `Free` sku tier.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the resource group in which to create the SignalR service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the client connection timeout. Defaults to `30`.
  final pulumi.Input<int?>? serverlessConnectionTimeoutInSeconds,

  /// Specifies the service mode. Possible values are `Classic`, `Default` and `Serverless`. Defaults to `Default`.
  final pulumi.Input<String?>? serviceMode,

  /// A `sku` block as documented below.
  required final pulumi.Input<ServiceSku> sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether to request client certificate during TLS handshake? Defaults to `false`.
  ///
  /// &gt; **Note:** `tlsClientCertEnabled` cannot be set to `true` in `Free` sku tier.
  final pulumi.Input<bool?>? tlsClientCertEnabled,

  /// An `upstreamEndpoint` block as documented below. Using this block requires the SignalR service to be Serverless. When creating multiple blocks they will be processed in the order they are defined in.
  final pulumi.Input<List<ServiceUpstreamEndpoint>?>? upstreamEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthEnabled': ?aadAuthEnabled,
      'connectivityLogsEnabled': ?connectivityLogsEnabled,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceCor>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) =>
                pulumi.Input.encodeList<ServiceCor, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'httpRequestLogsEnabled': ?httpRequestLogsEnabled,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'liveTrace':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceLiveTrace,
            Map<String, dynamic>
          >(liveTrace, (value) => value.toMap()),
      'liveTraceEnabled': ?liveTraceEnabled,
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'messagingLogsEnabled': ?messagingLogsEnabled,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'serverlessConnectionTimeoutInSeconds':
          ?serverlessConnectionTimeoutInSeconds,
      'serviceMode': ?serviceMode,
      'sku': pulumi.Input.mapInputValue<ServiceSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'tlsClientCertEnabled': ?tlsClientCertEnabled,
      'upstreamEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceUpstreamEndpoint>,
            List<Map<String, dynamic>>
          >(
            upstreamEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceUpstreamEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthEnabled: pulumi.decodeOptionalInput(
        map['aadAuthEnabled'],
        pulumi.decodeBool,
      ),
      connectivityLogsEnabled: pulumi.decodeOptionalInput(
        map['connectivityLogsEnabled'],
        pulumi.decodeBool,
      ),
      cors: pulumi.decodeOptionalInput(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, ServiceCor.fromMap),
      ),
      httpRequestLogsEnabled: pulumi.decodeOptionalInput(
        map['httpRequestLogsEnabled'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServiceIdentity.fromMap,
      ),
      liveTrace: pulumi.decodeOptionalObjectInput(
        map['liveTrace'],
        ServiceLiveTrace.fromMap,
      ),
      liveTraceEnabled: pulumi.decodeOptionalInput(
        map['liveTraceEnabled'],
        pulumi.decodeBool,
      ),
      localAuthEnabled: pulumi.decodeOptionalInput(
        map['localAuthEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      messagingLogsEnabled: pulumi.decodeOptionalInput(
        map['messagingLogsEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverlessConnectionTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['serverlessConnectionTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      serviceMode: pulumi.decodeOptionalInput(
        map['serviceMode'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], ServiceSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tlsClientCertEnabled: pulumi.decodeOptionalInput(
        map['tlsClientCertEnabled'],
        pulumi.decodeBool,
      ),
      upstreamEndpoints: pulumi.decodeOptionalInput(
        map['upstreamEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceUpstreamEndpoint.fromMap),
      ),
    );
  }
}
