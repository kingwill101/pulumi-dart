import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a mapping from an AWS IAM user to a Kubernetes user and groups.
class const UserMapping({
  /// A list of groups within Kubernetes to which the user is mapped to.
  required final pulumi.Input<List<String>> groups,

  /// The ARN of the IAM user to add.
  required final pulumi.Input<String> userArn,

  /// The user name within Kubernetes to map to the IAM user. By default, the user name is the ARN of the IAM user.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groups': groups,
      'userArn': userArn,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userArn: pulumi.decodeInput(map['userArn'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
