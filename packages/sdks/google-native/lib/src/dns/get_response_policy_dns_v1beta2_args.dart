// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dns_v1beta2_get_response_policy_dns_v1beta2_args_doc}
/// Arguments for getResponsePolicy.
/// {@endtemplate}
/// {@macro pulumi_dns_v1beta2_get_response_policy_dns_v1beta2_args_doc}
class const GetResponsePolicyDnsV1beta2Args({
  final pulumi.Input<String?>? clientOperationId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> responsePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientOperationId': ?clientOperationId,
      'project': ?project,
      'responsePolicy': responsePolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientOperationId: pulumi.decodeOptionalInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      responsePolicy: pulumi.decodeInput(
        map['responsePolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
