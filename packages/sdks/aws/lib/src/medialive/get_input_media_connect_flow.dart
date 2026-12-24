// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInputMediaConnectFlow({
  /// ARN of the MediaConnect Flow.
  required final pulumi.Input<String> flowArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'flowArn': flowArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flowArn: pulumi.decodeInput(map['flowArn'], pulumi.decodeString),
    );
  }
}
