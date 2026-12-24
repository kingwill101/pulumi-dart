// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupTag({
  /// Key.
  required final pulumi.Input<String> key,

  /// Whether the tag is propagated to Amazon EC2 instances launched via this ASG.
  required final pulumi.Input<bool> propagateAtLaunch,

  /// Value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'propagateAtLaunch': propagateAtLaunch,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      propagateAtLaunch: pulumi.decodeInput(
        map['propagateAtLaunch'],
        pulumi.decodeBool,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
