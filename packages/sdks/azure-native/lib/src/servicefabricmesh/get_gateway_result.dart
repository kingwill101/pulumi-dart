// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_config_response.dart';
import 'network_ref_response.dart';
import 'tcp_config_response.dart';

/// Result data returned by getGateway.
class const GetGatewayResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// User readable description of the gateway.
  final String? description,

  /// Network that the Application is using.
  final NetworkRefResponse? destinationNetwork,

  /// Configuration for http connectivity for this gateway.
  final List<HttpConfigResponse>? http,

  /// Fully qualified identifier for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// IP address of the gateway. This is populated in the response and is ignored for incoming requests.
  final String? ipAddress,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// State of the resource.
  final String? provisioningState,

  /// Network the gateway should listen on for requests.
  final NetworkRefResponse? sourceNetwork,

  /// Status of the resource.
  final String? status,

  /// Gives additional information about the current status of the gateway.
  final String? statusDetails,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Configuration for tcp connectivity for this gateway.
  final List<TcpConfigResponse>? tcp,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'destinationNetwork': ?destinationNetwork?.toMap(),
      'http': ?switch (http) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<HttpConfigResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ipAddress': ?ipAddress,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sourceNetwork': ?sourceNetwork?.toMap(),
      'status': ?status,
      'statusDetails': ?statusDetails,
      'tags': ?tags,
      'tcp': ?switch (tcp) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TcpConfigResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destinationNetwork: pulumi.decodeNullableObject(
        map['destinationNetwork'],
        NetworkRefResponse.fromMap,
      ),
      http: pulumi.decodeOptional(
        map['http'],
        (value) => pulumi.decodeObjectList(value, HttpConfigResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceNetwork: pulumi.decodeNullableObject(
        map['sourceNetwork'],
        NetworkRefResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusDetails: pulumi.decodeOptional(
        map['statusDetails'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tcp: pulumi.decodeOptional(
        map['tcp'],
        (value) => pulumi.decodeObjectList(value, TcpConfigResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
