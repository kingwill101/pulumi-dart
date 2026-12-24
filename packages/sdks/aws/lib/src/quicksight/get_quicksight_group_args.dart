// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_quicksight_get_quicksight_group_get_quicksight_group_args_doc}
/// Arguments for getQuicksightGroup.
/// {@endtemplate}
/// {@macro pulumi_quicksight_get_quicksight_group_get_quicksight_group_args_doc}
class const GetQuicksightGroupArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Name of the group that you want to match.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> groupName,

  /// QuickSight namespace. Defaults to `default`.
  final pulumi.Input<String?>? namespace,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'groupName': groupName,
      'namespace': ?namespace,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
