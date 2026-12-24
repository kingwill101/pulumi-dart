// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datacatalog_v1beta1_get_taxonomy_policy_tag_iam_policy_datacatalog_v1beta1_args_doc}
/// Arguments for getTaxonomyPolicyTagIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_datacatalog_v1beta1_get_taxonomy_policy_tag_iam_policy_datacatalog_v1beta1_args_doc}
class const GetTaxonomyPolicyTagIamPolicyDatacatalogV1beta1Args({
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
