// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TagTag({
  /// Tag name.
  required final pulumi.Input<String> key,

  /// Whether to propagate the tags to instances launched by the ASG.
  required final pulumi.Input<bool> propagateAtLaunch,

  /// Tag value.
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
