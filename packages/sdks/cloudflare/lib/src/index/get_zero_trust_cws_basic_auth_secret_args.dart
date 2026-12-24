// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_basic_auth_secret_filter.dart';

/// {@template pulumi_index_get_zero_trust_cws_basic_auth_secret_get_zero_trust_cws_basic_auth_secret_args_doc}
/// Arguments for getZeroTrustCwsBasicAuthSecret.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_basic_auth_secret_get_zero_trust_cws_basic_auth_secret_args_doc}
class const GetZeroTrustCwsBasicAuthSecretArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// ID of the parent credential
  required final pulumi.Input<String> credentialId,
  final pulumi.Input<GetZeroTrustCwsBasicAuthSecretFilter?>? filter,

  /// ID of the secret to retrieve
  final pulumi.Input<String?>? secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'credentialId': credentialId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsBasicAuthSecretFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'secretId': ?secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      credentialId: pulumi.decodeInput(
        map['credentialId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCwsBasicAuthSecretFilter.fromMap,
      ),
      secretId: pulumi.decodeOptionalInput(
        map['secretId'],
        pulumi.decodeString,
      ),
    );
  }
}
