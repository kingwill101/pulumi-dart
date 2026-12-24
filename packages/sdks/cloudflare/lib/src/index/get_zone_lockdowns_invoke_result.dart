// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_lockdowns_result.dart';

/// Result data returned by getZoneLockdowns.
class const GetZoneLockdownsInvokeResult({
  /// The timestamp of when the rule was created.
  final String? createdOn,

  /// A string to search for in the description of existing rules.
  final String? description,

  /// A string to search for in the description of existing rules.
  final String? descriptionSearch,

  /// A single IP address to search for in existing rules.
  final String? ip,

  /// A single IP address range to search for in existing rules.
  final String? ipRangeSearch,

  /// A single IP address to search for in existing rules.
  final String? ipSearch,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The timestamp of when the rule was last modified.
  final String? modifiedOn,

  /// The priority of the rule to control the processing order. A lower number indicates higher priority. If not provided, any rules with a configured priority will be processed before rules without a priority.
  final double? priority,

  /// The items returned by the data source
  final List<GetZoneLockdownsResult>? results,

  /// A single URI to search for in the list of URLs of existing rules.
  final String? uriSearch,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'description': ?description,
      'descriptionSearch': ?descriptionSearch,
      'ip': ?ip,
      'ipRangeSearch': ?ipRangeSearch,
      'ipSearch': ?ipSearch,
      'maxItems': ?maxItems,
      'modifiedOn': ?modifiedOn,
      'priority': ?priority,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetZoneLockdownsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'uriSearch': ?uriSearch,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      descriptionSearch: pulumi.decodeOptional(
        map['descriptionSearch'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeOptional(map['ip'], pulumi.decodeString),
      ipRangeSearch: pulumi.decodeOptional(
        map['ipRangeSearch'],
        pulumi.decodeString,
      ),
      ipSearch: pulumi.decodeOptional(map['ipSearch'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeNumber),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetZoneLockdownsResult.fromMap),
      ),
      uriSearch: pulumi.decodeOptional(map['uriSearch'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
