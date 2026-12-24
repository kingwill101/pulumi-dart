// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_identity.dart';
import 'service_live_trace.dart';

/// Input properties used for looking up and filtering Service resources.
class const ServiceState({
  /// Whether to enable AAD auth? Defaults to `true`.
  final pulumi.Input<bool?>? aadAuthEnabled,

  /// Specifies the number of units associated with this Web PubSub resource. Valid values are `1`, `2`, `3`, `4`, `5`, `6`, `7`, `8`, `9`, `10`, `20`, `30`, `40`, `50`, `60`, `70`, `80`, `90`, `100`, `200`, `300`, `400`, `500`, `600`, `700`, `800`, `900` and `1000`.
  ///
  /// &gt; **Note:** The valid capacity range for sku `Free_F1` is `1`, for sku `Premium_P2` is from `100` to `1000`, and from `1` to `100` for sku `Standard_S1` and `Premium_P1`.
  final pulumi.Input<int?>? capacity,

  /// The publicly accessible IP of the Web PubSub service.
  final pulumi.Input<String?>? externalIp,

  /// The FQDN of the Web PubSub service.
  final pulumi.Input<String?>? hostname,

  /// An `identity` block as defined below.
  final pulumi.Input<ServiceIdentity?>? identity,

  /// A `liveTrace` block as defined below.
  final pulumi.Input<ServiceLiveTrace?>? liveTrace,

  /// Whether to enable local auth? Defaults to `true`.
  final pulumi.Input<bool?>? localAuthEnabled,

  /// Specifies the supported Azure location where the Web PubSub service exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Web PubSub service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The primary access key for the Web PubSub service.
  final pulumi.Input<String?>? primaryAccessKey,

  /// The primary connection string for the Web PubSub service.
  final pulumi.Input<String?>? primaryConnectionString,

  /// Whether to enable public network access? Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The publicly accessible port of the Web PubSub service which is designed for browser/client use.
  final pulumi.Input<int?>? publicPort,

  /// The name of the resource group in which to create the Web PubSub service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The secondary access key for the Web PubSub service.
  final pulumi.Input<String?>? secondaryAccessKey,

  /// The secondary connection string for the Web PubSub service.
  final pulumi.Input<String?>? secondaryConnectionString,

  /// The publicly accessible port of the Web PubSub service which is designed for customer server side use.
  final pulumi.Input<int?>? serverPort,

  /// Specifies which SKU to use. Possible values are `Free_F1`, `Standard_S1`, `Premium_P1` and `Premium_P2`.
  final pulumi.Input<String?>? sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether to request client certificate during TLS handshake? Defaults to `false`.
  final pulumi.Input<bool?>? tlsClientCertEnabled,
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthEnabled': ?aadAuthEnabled,
      'capacity': ?capacity,
      'externalIp': ?externalIp,
      'hostname': ?hostname,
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
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'name': ?name,
      'primaryAccessKey': ?primaryAccessKey,
      'primaryConnectionString': ?primaryConnectionString,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'publicPort': ?publicPort,
      'resourceGroupName': ?resourceGroupName,
      'secondaryAccessKey': ?secondaryAccessKey,
      'secondaryConnectionString': ?secondaryConnectionString,
      'serverPort': ?serverPort,
      'sku': ?sku,
      'tags': ?tags,
      'tlsClientCertEnabled': ?tlsClientCertEnabled,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthEnabled: pulumi.decodeOptionalInput(
        map['aadAuthEnabled'],
        pulumi.decodeBool,
      ),
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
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
        ServiceIdentity.fromMap,
      ),
      liveTrace: pulumi.decodeOptionalObjectInput(
        map['liveTrace'],
        ServiceLiveTrace.fromMap,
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
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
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
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tlsClientCertEnabled: pulumi.decodeOptionalInput(
        map['tlsClientCertEnabled'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
