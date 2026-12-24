// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourcePermission({
  /// Set of IAM actions to grant or revoke permissions on. Max of 16 items.
  required final pulumi.Input<List<String>> actions,

  /// ARN of the principal.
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
