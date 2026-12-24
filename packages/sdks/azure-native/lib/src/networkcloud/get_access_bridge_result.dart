// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_bridge_endpoint_response.dart';
import 'access_bridge_security_rule_response.dart';
import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAccessBridge.
class const GetAccessBridgeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The detailed status reported by the access bridge.
  final String? detailedStatus,

  /// The descriptive message that accompanies the detailed status.
  final String? detailedStatusMessage,

  /// The observed endpoints that clients should use to reach the access bridge.
  final List<AccessBridgeEndpointResponse>? endpoints,

  /// "If etag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.")
  final String? etag,

  /// The extended location of the resource. This property is required when creating the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The IPv4 subnet from which the access bridge allocates an address. This subnet must be part of the internal network specified by networkId.
  final String? ipv4ConnectedPrefix,

  /// The IPv6 subnet from which the access bridge allocates an address. This subnet must be part of the internal network specified by networkId.
  final String? ipv6ConnectedPrefix,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The resource ID of the internal network in a layer 3 isolation domain containing the IP subnets to use.
  final String? networkId,

  /// The protocol advertised by the access bridge endpoints.
  final String? protocol,

  /// The provisioning state of the access bridge.
  final String? provisioningState,

  /// The list of security rules enforced by the access bridge.
  final List<AccessBridgeSecurityRuleResponse>? securityRules,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AccessBridgeEndpointResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'ipv4ConnectedPrefix': ?ipv4ConnectedPrefix,
      'ipv6ConnectedPrefix': ?ipv6ConnectedPrefix,
      'location': ?location,
      'name': ?name,
      'networkId': ?networkId,
      'protocol': ?protocol,
      'provisioningState': ?provisioningState,
      'securityRules': ?switch (securityRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AccessBridgeSecurityRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessBridgeEndpointResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv4ConnectedPrefix: pulumi.decodeOptional(
        map['ipv4ConnectedPrefix'],
        pulumi.decodeString,
      ),
      ipv6ConnectedPrefix: pulumi.decodeOptional(
        map['ipv6ConnectedPrefix'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkId: pulumi.decodeOptional(map['networkId'], pulumi.decodeString),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      securityRules: pulumi.decodeOptional(
        map['securityRules'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessBridgeSecurityRuleResponse.fromMap,
        ),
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
    );
  }
}
