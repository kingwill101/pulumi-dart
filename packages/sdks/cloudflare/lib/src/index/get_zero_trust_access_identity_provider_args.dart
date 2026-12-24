// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_identity_provider_filter.dart';

/// {@template pulumi_index_get_zero_trust_access_identity_provider_get_zero_trust_access_identity_provider_args_doc}
/// Arguments for getZeroTrustAccessIdentityProvider.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_identity_provider_get_zero_trust_access_identity_provider_args_doc}
class const GetZeroTrustAccessIdentityProviderArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustAccessIdentityProviderFilter?>? filter,

  /// UUID.
  final pulumi.Input<String?>? identityProviderId,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustAccessIdentityProviderFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'identityProviderId': ?identityProviderId,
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
        GetZeroTrustAccessIdentityProviderFilter.fromMap,
      ),
      identityProviderId: pulumi.decodeOptionalInput(
        map['identityProviderId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
