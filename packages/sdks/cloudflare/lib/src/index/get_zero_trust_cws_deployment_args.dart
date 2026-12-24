// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_deployment_filter.dart';

/// {@template pulumi_index_get_zero_trust_cws_deployment_get_zero_trust_cws_deployment_args_doc}
/// Arguments for getZeroTrustCwsDeployment.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_deployment_get_zero_trust_cws_deployment_args_doc}
class const GetZeroTrustCwsDeploymentArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// ID of the deployment to retrieve
  final pulumi.Input<String?>? deploymentId,
  final pulumi.Input<GetZeroTrustCwsDeploymentFilter?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'deploymentId': ?deploymentId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsDeploymentFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCwsDeploymentFilter.fromMap,
      ),
    );
  }
}
