import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a mapping from an AWS IAM role to a Kubernetes user and groups.
class const RoleMapping({
  /// A list of groups within Kubernetes to which the role is mapped.
  required final pulumi.Input<List<String>> groups,

  /// The ARN of the IAM role to add.
  required final pulumi.Input<String> roleArn,

  /// The user name within Kubernetes to map to the IAM role. By default, the user name is the ARN of the IAM role.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groups': groups,
      'roleArn': roleArn,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
