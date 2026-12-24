// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_service_token_filter.dart';

/// {@template pulumi_index_get_zero_trust_access_service_token_get_zero_trust_access_service_token_args_doc}
/// Arguments for getZeroTrustAccessServiceToken.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_service_token_get_zero_trust_access_service_token_args_doc}
class const GetZeroTrustAccessServiceTokenArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustAccessServiceTokenFilter?>? filter,

  /// UUID.
  final pulumi.Input<String?>? serviceTokenId,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustAccessServiceTokenFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'serviceTokenId': ?serviceTokenId,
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
        GetZeroTrustAccessServiceTokenFilter.fromMap,
      ),
      serviceTokenId: pulumi.decodeOptionalInput(
        map['serviceTokenId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
