// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_application_filter.dart';

/// {@template pulumi_index_get_zero_trust_access_application_get_zero_trust_access_application_args_doc}
/// Arguments for getZeroTrustAccessApplication.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_application_get_zero_trust_access_application_args_doc}
class const GetZeroTrustAccessApplicationArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Identifier.
  final pulumi.Input<String?>? appId,
  final pulumi.Input<GetZeroTrustAccessApplicationFilter?>? filter,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appId': ?appId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustAccessApplicationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustAccessApplicationFilter.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
