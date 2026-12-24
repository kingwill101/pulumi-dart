// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectBuildBatchConfigRestrictions({
  /// An array of strings that specify the compute types that are allowed for the batch
  /// build.
  /// See [Build environment compute types](https://docs.aws.amazon.com/codebuild/latest/userguide/build-env-ref-compute-types.html)
  /// in the AWS CodeBuild User Guide for these values.
  final pulumi.Input<List<String>?>? computeTypesAlloweds,

  /// Specifies the maximum number of builds allowed.
  final pulumi.Input<int?>? maximumBuildsAllowed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeTypesAlloweds': ?computeTypesAlloweds,
      'maximumBuildsAllowed': ?maximumBuildsAllowed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeTypesAlloweds: pulumi.decodeOptionalInput(
        map['computeTypesAlloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maximumBuildsAllowed: pulumi.decodeOptionalInput(
        map['maximumBuildsAllowed'],
        pulumi.decodeInt,
      ),
    );
  }
}
