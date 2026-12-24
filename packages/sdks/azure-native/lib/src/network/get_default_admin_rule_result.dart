// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_prefix_item_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDefaultAdminRule.
class const GetDefaultAdminRuleResult({
  /// Indicates the access allowed for this particular rule
  final String? access,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A description for this rule. Restricted to 140 chars.
  final String? description,

  /// The destination port ranges.
  final List<String>? destinationPortRanges,

  /// The destination address prefixes. CIDR or destination IP ranges.
  final List<AddressPrefixItemResponse>? destinations,

  /// Indicates if the traffic matched against the rule in inbound or outbound.
  final String? direction,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Default rule flag.
  final String? flag,

  /// Resource ID.
  final String? id,

  /// Whether the rule is custom or default.
  /// Expected value is 'Default'.
  final String? kind,

  /// Resource name.
  final String? name,

  /// The priority of the rule. The value can be between 1 and 4096. The priority number must be unique for each rule in the collection. The lower the priority number, the higher the priority of the rule.
  final int? priority,

  /// Network protocol this rule applies to.
  final String? protocol,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Unique identifier for this resource.
  final String? resourceGuid,

  /// The source port ranges.
  final List<String>? sourcePortRanges,

  /// The CIDR or source IP ranges.
  final List<AddressPrefixItemResponse>? sources,

  /// The system metadata related to this resource.
  final SystemDataResponse? systemData,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': ?access,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'destinationPortRanges': ?destinationPortRanges,
      'destinations': ?switch (destinations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AddressPrefixItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'direction': ?direction,
      'etag': ?etag,
      'flag': ?flag,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'priority': ?priority,
      'protocol': ?protocol,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'sourcePortRanges': ?sourcePortRanges,
      'sources': ?switch (sources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AddressPrefixItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeOptional(map['access'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destinationPortRanges: pulumi.decodeOptional(
        map['destinationPortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinations: pulumi.decodeOptional(
        map['destinations'],
        (value) =>
            pulumi.decodeObjectList(value, AddressPrefixItemResponse.fromMap),
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      flag: pulumi.decodeOptional(map['flag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      sourcePortRanges: pulumi.decodeOptional(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sources: pulumi.decodeOptional(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, AddressPrefixItemResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
