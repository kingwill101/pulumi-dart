// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_lockdown_filter.dart';

/// {@template pulumi_index_get_zone_lockdown_get_zone_lockdown_args_doc}
/// Arguments for getZoneLockdown.
/// {@endtemplate}
/// {@macro pulumi_index_get_zone_lockdown_get_zone_lockdown_args_doc}
class const GetZoneLockdownArgs({
  final pulumi.Input<GetZoneLockdownFilter?>? filter,

  /// The unique identifier of the Zone Lockdown rule.
  final pulumi.Input<String?>? lockDownsId,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZoneLockdownFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'lockDownsId': ?lockDownsId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZoneLockdownFilter.fromMap,
      ),
      lockDownsId: pulumi.decodeOptionalInput(
        map['lockDownsId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
