// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networksecurity_v1beta1_get_tls_inspection_policy_networksecurity_v1beta1_args_doc}
/// Arguments for getTlsInspectionPolicy.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_get_tls_inspection_policy_networksecurity_v1beta1_args_doc}
class const GetTlsInspectionPolicyNetworksecurityV1beta1Args({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> tlsInspectionPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'tlsInspectionPolicyId': tlsInspectionPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tlsInspectionPolicyId: pulumi.decodeInput(
        map['tlsInspectionPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
