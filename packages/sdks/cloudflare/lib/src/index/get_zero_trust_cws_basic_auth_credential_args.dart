// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_basic_auth_credential_filter.dart';

/// {@template pulumi_index_get_zero_trust_cws_basic_auth_credential_get_zero_trust_cws_basic_auth_credential_args_doc}
/// Arguments for getZeroTrustCwsBasicAuthCredential.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_basic_auth_credential_get_zero_trust_cws_basic_auth_credential_args_doc}
class const GetZeroTrustCwsBasicAuthCredentialArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// ID of the credential to retrieve
  final pulumi.Input<String?>? credentialId,
  final pulumi.Input<GetZeroTrustCwsBasicAuthCredentialFilter?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'credentialId': ?credentialId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsBasicAuthCredentialFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      credentialId: pulumi.decodeOptionalInput(
        map['credentialId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCwsBasicAuthCredentialFilter.fromMap,
      ),
    );
  }
}
