// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_workload_identity_pool_openid_config_get_workload_identity_pool_openid_config_args_doc}
/// Arguments for getWorkloadIdentityPoolOpenidConfig.
/// {@endtemplate}
/// {@macro pulumi_iam_get_workload_identity_pool_openid_config_get_workload_identity_pool_openid_config_args_doc}
class const GetWorkloadIdentityPoolOpenidConfigArgs({
  /// The OIDC discovery URI.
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
