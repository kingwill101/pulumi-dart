// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message storing the instance configuration.
class const InstanceConfigResponse({
  /// The instance size of this the instance configuration.
  required final pulumi.Input<String> instanceSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceSize': instanceSize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSize: pulumi.decodeInput(
        map['instanceSize'],
        pulumi.decodeString,
      ),
    );
  }
}
