// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_external_access_rule_destination_ip_range.dart';
import 'get_external_access_rule_source_ip_range.dart';

/// Result data returned by getExternalAccessRule.
class const GetExternalAccessRuleResult({
  final String? action,
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final List<GetExternalAccessRuleDestinationIpRange>? destinationIpRanges,
  final List<String>? destinationPorts,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipProtocol,
  final String? name,
  final String? parent,
  final int? priority,
  final List<GetExternalAccessRuleSourceIpRange>? sourceIpRanges,
  final List<String>? sourcePorts,
  final String? state,
  final String? uid,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'destinationIpRanges': ?switch (destinationIpRanges) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExternalAccessRuleDestinationIpRange,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'destinationPorts': ?destinationPorts,
      'id': ?id,
      'ipProtocol': ?ipProtocol,
      'name': ?name,
      'parent': ?parent,
      'priority': ?priority,
      'sourceIpRanges': ?switch (sourceIpRanges) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExternalAccessRuleSourceIpRange,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourcePorts': ?sourcePorts,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destinationIpRanges: pulumi.decodeOptional(
        map['destinationIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExternalAccessRuleDestinationIpRange.fromMap,
        ),
      ),
      destinationPorts: pulumi.decodeOptional(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipProtocol: pulumi.decodeOptional(map['ipProtocol'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      sourceIpRanges: pulumi.decodeOptional(
        map['sourceIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExternalAccessRuleSourceIpRange.fromMap,
        ),
      ),
      sourcePorts: pulumi.decodeOptional(
        map['sourcePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
