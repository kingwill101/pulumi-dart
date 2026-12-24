// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_workload_identity_pool_jwks_get_workload_identity_pool_jwks_args_doc}
/// Arguments for getWorkloadIdentityPoolJwks.
/// {@endtemplate}
/// {@macro pulumi_iam_get_workload_identity_pool_jwks_get_workload_identity_pool_jwks_args_doc}
class const GetWorkloadIdentityPoolJwksArgs({
  /// The JWKS URI to retrieve the public keys from (e.g. from `google_iam_workload_identity_pool_openid_config.jwks_uri`).
  ///
  /// - - -
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceName': resourceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
