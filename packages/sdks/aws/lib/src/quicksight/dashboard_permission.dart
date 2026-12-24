// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardPermission({
  /// List of IAM actions to grant or revoke permissions on.
  required final pulumi.Input<List<String>> actions,

  /// ARN of the principal. See the [ResourcePermission documentation](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_ResourcePermission.html) for the applicable ARN values.
  required final pulumi.Input<String> principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actions': actions, 'principal': principal};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
    );
  }
}
