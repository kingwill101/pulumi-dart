// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_config.dart';
import 'network_ref.dart';
import 'tcp_config.dart';

/// {@template pulumi_servicefabricmesh_gateway_args_doc}
/// The set of arguments for Gateway.
/// {@endtemplate}
/// {@macro pulumi_servicefabricmesh_gateway_args_doc}
class const GatewayArgs({
  /// User readable description of the gateway.
  final pulumi.Input<String?>? description,

  /// Network that the Application is using.
  required final pulumi.Input<NetworkRef> destinationNetwork,

  /// The identity of the gateway.
  final pulumi.Input<String?>? gatewayResourceName,

  /// Configuration for http connectivity for this gateway.
  final pulumi.Input<List<HttpConfig>?>? http,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Azure resource group name
  required final pulumi.Input<String> resourceGroupName,

  /// Network the gateway should listen on for requests.
  required final pulumi.Input<NetworkRef> sourceNetwork,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration for tcp connectivity for this gateway.
  final pulumi.Input<List<TcpConfig>?>? tcp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationNetwork':
          pulumi.Input.mapInputValue<NetworkRef, Map<String, dynamic>>(
            destinationNetwork,
            (value) => value.toMap(),
          ),
      'gatewayResourceName': ?gatewayResourceName,
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpConfig>,
            List<Map<String, dynamic>>
          >(
            http,
            (value) =>
                pulumi.Input.encodeList<HttpConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sourceNetwork':
          pulumi.Input.mapInputValue<NetworkRef, Map<String, dynamic>>(
            sourceNetwork,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            List<TcpConfig>,
            List<Map<String, dynamic>>
          >(
            tcp,
            (value) => pulumi.Input.encodeList<TcpConfig, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationNetwork: pulumi.decodeObjectInput(
        map['destinationNetwork'],
        NetworkRef.fromMap,
      ),
      gatewayResourceName: pulumi.decodeOptionalInput(
        map['gatewayResourceName'],
        pulumi.decodeString,
      ),
      http: pulumi.decodeOptionalInput(
        map['http'],
        (value) => pulumi.decodeObjectList(value, HttpConfig.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceNetwork: pulumi.decodeObjectInput(
        map['sourceNetwork'],
        NetworkRef.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tcp: pulumi.decodeOptionalInput(
        map['tcp'],
        (value) => pulumi.decodeObjectList(value, TcpConfig.fromMap),
      ),
    );
  }
}
