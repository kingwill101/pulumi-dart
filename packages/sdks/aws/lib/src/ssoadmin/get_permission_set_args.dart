// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssoadmin_get_permission_set_get_permission_set_args_doc}
/// Arguments for getPermissionSet.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_get_permission_set_get_permission_set_args_doc}
class const GetPermissionSetArgs({
  /// ARN of the permission set.
  final pulumi.Input<String?>? arn,

  /// ARN of the SSO Instance associated with the permission set.
  required final pulumi.Input<String> instanceArn,

  /// Name of the SSO Permission Set.
  ///
  /// &gt; **NOTE:** Either `arn` or `name` must be configured.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'instanceArn': instanceArn,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
