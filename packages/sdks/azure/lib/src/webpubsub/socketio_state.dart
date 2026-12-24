// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'socketio_identity.dart';
import 'socketio_sku.dart';

/// Input properties used for looking up and filtering Socketio resources.
class const SocketioState({
  /// Whether Azure Active Directory authentication is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? aadAuthEnabled,

  /// The publicly accessible IP address of the Web PubSub Service.
  final pulumi.Input<String?>? externalIp,

  /// The FQDN of the Web PubSub Service.
  final pulumi.Input<String?>? hostname,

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

  /// The primary access key for the Web PubSub Service.
  final pulumi.Input<String?>? primaryAccessKey,

  /// The primary connection string for the Web PubSub Service.
  final pulumi.Input<String?>? primaryConnectionString,

  /// Whether public network access is enabled. Defaults to `Enabled`. Possible values are `Enabled` and `Disabled`.
  ///
  /// &gt; **Note:** `publicNetworkAccess` cannot be set to `Disabled` when `sku` is `Free_F1`.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The publicly accessible port for client-side usage of the Web PubSub Service.
  final pulumi.Input<int?>? publicPort,

  /// The name of the Resource Group where the Web PubSub Service should exist. Changing this forces a new Web PubSub Service to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The secondary access key for the Web PubSub Service.
  final pulumi.Input<String?>? secondaryAccessKey,

  /// The secondary connection string for the Web PubSub Service.
  final pulumi.Input<String?>? secondaryConnectionString,

  /// The publicly accessible port for server-side usage of the Web PubSub Service.
  final pulumi.Input<int?>? serverPort,

  /// The service mode of this Web PubSub Service. Defaults to `Default`. Possible values are `Default` and `Serverless`.
  final pulumi.Input<String?>? serviceMode,

  /// One or more `sku` blocks as defined below.
  final pulumi.Input<SocketioSku?>? sku,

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
      'externalIp': ?externalIp,
      'hostname': ?hostname,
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
      'primaryAccessKey': ?primaryAccessKey,
      'primaryConnectionString': ?primaryConnectionString,
      'publicNetworkAccess': ?publicNetworkAccess,
      'publicPort': ?publicPort,
      'resourceGroupName': ?resourceGroupName,
      'secondaryAccessKey': ?secondaryAccessKey,
      'secondaryConnectionString': ?secondaryConnectionString,
      'serverPort': ?serverPort,
      'serviceMode': ?serviceMode,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SocketioSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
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
      externalIp: pulumi.decodeOptionalInput(
        map['externalIp'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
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
      primaryAccessKey: pulumi.decodeOptionalInput(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      primaryConnectionString: pulumi.decodeOptionalInput(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      publicPort: pulumi.decodeOptionalInput(
        map['publicPort'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptionalInput(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptionalInput(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      serverPort: pulumi.decodeOptionalInput(
        map['serverPort'],
        pulumi.decodeInt,
      ),
      serviceMode: pulumi.decodeOptionalInput(
        map['serviceMode'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], SocketioSku.fromMap),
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
