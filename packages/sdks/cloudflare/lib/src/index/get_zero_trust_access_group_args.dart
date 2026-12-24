// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_group_filter.dart';

/// {@template pulumi_index_get_zero_trust_access_group_get_zero_trust_access_group_args_doc}
/// Arguments for getZeroTrustAccessGroup.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_group_get_zero_trust_access_group_args_doc}
class const GetZeroTrustAccessGroupArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustAccessGroupFilter?>? filter,

  /// UUID.
  final pulumi.Input<String?>? groupId,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustAccessGroupFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'groupId': ?groupId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustAccessGroupFilter.fromMap,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
