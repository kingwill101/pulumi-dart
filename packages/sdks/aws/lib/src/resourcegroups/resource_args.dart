// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resourcegroups_resource_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_resourcegroups_resource_resource_args_doc}
class const ResourceArgs({
  /// Name or ARN of the resource group to add resources to.
  required final pulumi.Input<String> groupArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the resource to be added to the group.
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupArn': groupArn,
      'region': ?region,
      'resourceArn': resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupArn: pulumi.decodeInput(map['groupArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}
