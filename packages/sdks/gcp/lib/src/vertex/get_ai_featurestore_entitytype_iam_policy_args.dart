// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vertex_get_ai_featurestore_entitytype_iam_policy_get_ai_featurestore_entitytype_iam_policy_args_doc}
/// Arguments for getAiFeaturestoreEntitytypeIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_vertex_get_ai_featurestore_entitytype_iam_policy_get_ai_featurestore_entitytype_iam_policy_args_doc}
class const GetAiFeaturestoreEntitytypeIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> entitytype,

  /// The name of the Featurestore to use, in the format projects/{project}/locations/{location}/featurestores/{featurestore}. Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> featurestore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entitytype': entitytype,
      'featurestore': featurestore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entitytype: pulumi.decodeInput(map['entitytype'], pulumi.decodeString),
      featurestore: pulumi.decodeInput(
        map['featurestore'],
        pulumi.decodeString,
      ),
    );
  }
}
