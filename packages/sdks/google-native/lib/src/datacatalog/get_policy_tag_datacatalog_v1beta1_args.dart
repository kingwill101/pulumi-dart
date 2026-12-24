// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datacatalog_v1beta1_get_policy_tag_datacatalog_v1beta1_args_doc}
/// Arguments for getPolicyTag.
/// {@endtemplate}
/// {@macro pulumi_datacatalog_v1beta1_get_policy_tag_datacatalog_v1beta1_args_doc}
class const GetPolicyTagDatacatalogV1beta1Args({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> policyTagId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> taxonomyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'policyTagId': policyTagId,
      'project': ?project,
      'taxonomyId': taxonomyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      policyTagId: pulumi.decodeInput(map['policyTagId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      taxonomyId: pulumi.decodeInput(map['taxonomyId'], pulumi.decodeString),
    );
  }
}
