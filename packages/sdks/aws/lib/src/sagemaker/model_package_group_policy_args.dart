// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sagemaker_model_package_group_policy_model_package_group_policy_args_doc}
/// The set of arguments for ModelPackageGroupPolicy.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_model_package_group_policy_model_package_group_policy_args_doc}
class const ModelPackageGroupPolicyArgs({
  /// The name of the model package group.
  required final pulumi.Input<String> modelPackageGroupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  required final pulumi.Input<String> resourcePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelPackageGroupName': modelPackageGroupName,
      'region': ?region,
      'resourcePolicy': resourcePolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelPackageGroupName: pulumi.decodeInput(
        map['modelPackageGroupName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourcePolicy: pulumi.decodeInput(
        map['resourcePolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
