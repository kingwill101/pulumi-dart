// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_gateway_hub.dart';
import 'get_security_gateway_proxy_protocol_config.dart';
import 'get_security_gateway_service_discovery.dart';

/// Result data returned by getSecurityGateway.
class const GetSecurityGatewayResult({
  final String? createTime,
  final String? delegatingServiceAccount,
  final String? deletionPolicy,
  final String? displayName,
  final List<String>? externalIps,
  final List<GetSecurityGatewayHub>? hubs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final List<Map<String, dynamic>>? loggings,
  final String? name,
  final String? project,
  final List<GetSecurityGatewayProxyProtocolConfig>? proxyProtocolConfigs,
  final String? securityGatewayId,
  final List<GetSecurityGatewayServiceDiscovery>? serviceDiscoveries,
  final String? state,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'delegatingServiceAccount': ?delegatingServiceAccount,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'externalIps': ?externalIps,
      'hubs': ?switch (hubs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSecurityGatewayHub, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'loggings': ?loggings,
      'name': ?name,
      'project': ?project,
      'proxyProtocolConfigs': ?switch (proxyProtocolConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecurityGatewayProxyProtocolConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'securityGatewayId': ?securityGatewayId,
      'serviceDiscoveries': ?switch (serviceDiscoveries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecurityGatewayServiceDiscovery,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      delegatingServiceAccount: pulumi.decodeOptional(
        map['delegatingServiceAccount'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      externalIps: pulumi.decodeOptional(
        map['externalIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hubs: pulumi.decodeOptional(
        map['hubs'],
        (value) =>
            pulumi.decodeObjectList(value, GetSecurityGatewayHub.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      loggings: pulumi.decodeOptional(
        map['loggings'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      proxyProtocolConfigs: pulumi.decodeOptional(
        map['proxyProtocolConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityGatewayProxyProtocolConfig.fromMap,
        ),
      ),
      securityGatewayId: pulumi.decodeOptional(
        map['securityGatewayId'],
        pulumi.decodeString,
      ),
      serviceDiscoveries: pulumi.decodeOptional(
        map['serviceDiscoveries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityGatewayServiceDiscovery.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
