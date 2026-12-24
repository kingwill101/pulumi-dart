// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyAction({
  /// The storage class to transition the image to. Required when 'type' is 'transition'. 'archive' is the only supported value.
  final pulumi.Input<String?>? targetStorageClass,

  /// The type of action to take. Either 'expire' or 'transition'.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetStorageClass': ?targetStorageClass,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetStorageClass: pulumi.decodeOptionalInput(
        map['targetStorageClass'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
