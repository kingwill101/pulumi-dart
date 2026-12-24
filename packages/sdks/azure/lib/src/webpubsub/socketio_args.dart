// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'socketio_identity.dart';
import 'socketio_sku.dart';

/// {@template pulumi_webpubsub_socketio_socketio_args_doc}
/// The set of arguments for Socketio.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_socketio_socketio_args_doc}
class const SocketioArgs({
  /// Whether Azure Active Directory authentication is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? aadAuthEnabled,

  /// An `identity` block as defined below.
  final pulumi.Input<SocketioIdentity?>? identity,

  /// Whether the connectivity log category for live trace is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? liveTraceConnectivityLogsEnabled,

  /// Whether the live trace tool is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? liveTraceEnabled,

  /// Whether the HTTP request log category for live trace is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? liveTraceHttpRequestLogsEnabled,

  /// Whether the messaging log category for live trace is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? liveTraceMessagingLogsEnabled,

  /// Whether local authentication using an access key is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthEnabled,

  /// The Azure Region where the Web PubSub Service should exist. Changing this forces a new Web PubSub Service to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Web PubSub Service. Changing this forces a new Web PubSub Service to be created.
  final pulumi.Input<String?>? name,

  /// Whether public network access is enabled. Defaults to `Enabled`. Possible values are `Enabled` and `Disabled`.
  ///
  /// &gt; **Note:** `publicNetworkAccess` cannot be set to `Disabled` when `sku` is `Free_F1`.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The name of the Resource Group where the Web PubSub Service should exist. Changing this forces a new Web PubSub Service to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The service mode of this Web PubSub Service. Defaults to `Default`. Possible values are `Default` and `Serverless`.
  final pulumi.Input<String?>? serviceMode,

  /// One or more `sku` blocks as defined below.
  required final pulumi.Input<SocketioSku> sku,

  /// A mapping of tags which should be assigned to the Web PubSub Service.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether the service should request a client certificate during a TLS handshake. Defaults to `false`.
  ///
  /// &gt; **Note:** `tlsClientCertEnabled` cannot be set to `true` when `sku` is `Free_F1`.
  final pulumi.Input<bool?>? tlsClientCertEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthEnabled': ?aadAuthEnabled,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SocketioIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'liveTraceConnectivityLogsEnabled': ?liveTraceConnectivityLogsEnabled,
      'liveTraceEnabled': ?liveTraceEnabled,
      'liveTraceHttpRequestLogsEnabled': ?liveTraceHttpRequestLogsEnabled,
      'liveTraceMessagingLogsEnabled': ?liveTraceMessagingLogsEnabled,
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'name': ?name,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'serviceMode': ?serviceMode,
      'sku': pulumi.Input.mapInputValue<SocketioSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'tlsClientCertEnabled': ?tlsClientCertEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthEnabled: pulumi.decodeOptionalInput(
        map['aadAuthEnabled'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SocketioIdentity.fromMap,
      ),
      liveTraceConnectivityLogsEnabled: pulumi.decodeOptionalInput(
        map['liveTraceConnectivityLogsEnabled'],
        pulumi.decodeBool,
      ),
      liveTraceEnabled: pulumi.decodeOptionalInput(
        map['liveTraceEnabled'],
        pulumi.decodeBool,
      ),
      liveTraceHttpRequestLogsEnabled: pulumi.decodeOptionalInput(
        map['liveTraceHttpRequestLogsEnabled'],
        pulumi.decodeBool,
      ),
      liveTraceMessagingLogsEnabled: pulumi.decodeOptionalInput(
        map['liveTraceMessagingLogsEnabled'],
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceMode: pulumi.decodeOptionalInput(
        map['serviceMode'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], SocketioSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tlsClientCertEnabled: pulumi.decodeOptionalInput(
        map['tlsClientCertEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
