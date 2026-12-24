// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workmail_group_group_args_doc}
/// The set of arguments for Group.
/// {@endtemplate}
/// {@macro pulumi_workmail_group_group_args_doc}
class const GroupArgs({
  /// Primary email address used to register the group with WorkMail.
  required final pulumi.Input<String> email,

  /// Whether to hide the group from the global address list.
  final pulumi.Input<bool?>? hiddenFromGlobalAddressList,

  /// Name of the group.
  final pulumi.Input<String?>? name,

  /// Identifier of the WorkMail organization where the group is managed.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> organizationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'hiddenFromGlobalAddressList': ?hiddenFromGlobalAddressList,
      'name': ?name,
      'organizationId': organizationId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      hiddenFromGlobalAddressList: pulumi.decodeOptionalInput(
        map['hiddenFromGlobalAddressList'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
