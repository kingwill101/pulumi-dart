// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterAclPolicyRule({
  /// The rule to be applied to the username. Ex: "on &gt;password123 ~* +@all"
  /// The format of the rule is defined by Redis OSS:
  /// https://redis.io/docs/latest/operate/oss_and_stack/management/security/acl/
  required final pulumi.Input<String> rule,

  /// Specifies the IAM user or service account to be added to the ACL policy.
  /// This username will be directly set on the Redis OSS.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rule': rule, 'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rule: pulumi.decodeInput(map['rule'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
