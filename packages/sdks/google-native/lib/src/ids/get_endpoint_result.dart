// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEndpoint.
class const GetEndpointResult({
  /// The create time timestamp.
  final String? createTime,

  /// User-provided description of the endpoint
  final String? description,

  /// The fully qualified URL of the endpoint's ILB Forwarding Rule.
  final String? endpointForwardingRule,

  /// The IP address of the IDS Endpoint's ILB.
  final String? endpointIp,

  /// The labels of the endpoint.
  final Map<String, String>? labels,

  /// The name of the endpoint.
  final String? name,

  /// The fully qualified URL of the network to which the IDS Endpoint is attached.
  final String? network,

  /// Lowest threat severity that this endpoint will alert on.
  final String? severity,

  /// Current state of the endpoint.
  final String? state,

  /// List of threat IDs to be excepted from generating alerts.
  final List<String>? threatExceptions,

  /// Whether the endpoint should report traffic logs in addition to threat logs.
  final bool? trafficLogs,

  /// The update time timestamp.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'endpointForwardingRule': ?endpointForwardingRule,
      'endpointIp': ?endpointIp,
      'labels': ?labels,
      'name': ?name,
      'network': ?network,
      'severity': ?severity,
      'state': ?state,
      'threatExceptions': ?threatExceptions,
      'trafficLogs': ?trafficLogs,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endpointForwardingRule: pulumi.decodeOptional(
        map['endpointForwardingRule'],
        pulumi.decodeString,
      ),
      endpointIp: pulumi.decodeOptional(map['endpointIp'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      threatExceptions: pulumi.decodeOptional(
        map['threatExceptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trafficLogs: pulumi.decodeOptional(map['trafficLogs'], pulumi.decodeBool),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
