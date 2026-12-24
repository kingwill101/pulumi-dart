// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionEventInvokeConfigDestinationConfigOnFailure({
  /// ARN of the destination resource. See the [Lambda Developer Guide](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async.html#invocation-async-destinations) for acceptable resource types and associated IAM permissions.
  required final pulumi.Input<String> destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destination': destination};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
    );
  }
}
