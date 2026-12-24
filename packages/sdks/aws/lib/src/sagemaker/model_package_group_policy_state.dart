// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ModelPackageGroupPolicy resources.
class const ModelPackageGroupPolicyState({
  /// The name of the model package group.
  final pulumi.Input<String?>? modelPackageGroupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<String?>? resourcePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelPackageGroupName': ?modelPackageGroupName,
      'region': ?region,
      'resourcePolicy': ?resourcePolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelPackageGroupName: pulumi.decodeOptionalInput(
        map['modelPackageGroupName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourcePolicy: pulumi.decodeOptionalInput(
        map['resourcePolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
