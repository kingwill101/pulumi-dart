// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_lockdown_configuration.dart';
import 'get_zone_lockdown_filter.dart';

/// Result data returned by getZoneLockdown.
class const GetZoneLockdownResult({
  /// A list of IP addresses or CIDR ranges that will be allowed to access the URLs specified in the Zone Lockdown rule. You can include any number of `ip` or `ipRange` configurations.
  final List<GetZoneLockdownConfiguration>? configurations,

  /// The timestamp of when the rule was created.
  final String? createdOn,

  /// An informative summary of the rule.
  final String? description,
  final GetZoneLockdownFilter? filter,

  /// The unique identifier of the Zone Lockdown rule.
  final String? id,

  /// The unique identifier of the Zone Lockdown rule.
  final String? lockDownsId,

  /// The timestamp of when the rule was last modified.
  final String? modifiedOn,

  /// When true, indicates that the rule is currently paused.
  final bool? paused,

  /// The URLs to include in the rule definition. You can use wildcards. Each entered URL will be escaped before use, which means you can only use simple wildcard patterns.
  final List<String>? urls,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurations': ?switch (configurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZoneLockdownConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdOn': ?createdOn,
      'description': ?description,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'lockDownsId': ?lockDownsId,
      'modifiedOn': ?modifiedOn,
      'paused': ?paused,
      'urls': ?urls,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurations: pulumi.decodeOptional(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZoneLockdownConfiguration.fromMap,
        ),
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZoneLockdownFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lockDownsId: pulumi.decodeOptional(
        map['lockDownsId'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      paused: pulumi.decodeOptional(map['paused'], pulumi.decodeBool),
      urls: pulumi.decodeOptional(
        map['urls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
