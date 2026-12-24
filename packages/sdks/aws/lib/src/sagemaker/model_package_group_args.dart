// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sagemaker_model_package_group_model_package_group_args_doc}
/// The set of arguments for ModelPackageGroup.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_model_package_group_model_package_group_args_doc}
class const ModelPackageGroupArgs({
  /// A description for the model group.
  final pulumi.Input<String?>? modelPackageGroupDescription,

  /// The name of the model group.
  required final pulumi.Input<String> modelPackageGroupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelPackageGroupDescription': ?modelPackageGroupDescription,
      'modelPackageGroupName': modelPackageGroupName,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelPackageGroupDescription: pulumi.decodeOptionalInput(
        map['modelPackageGroupDescription'],
        pulumi.decodeString,
      ),
      modelPackageGroupName: pulumi.decodeInput(
        map['modelPackageGroupName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
