// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionEndpointThrottleConfig({
  /// Maximum request rate for the endpoint, in requests per second. The service only accepts quantized values: `0`, `100`-`1000` in steps of 100, and `2000`-`10000` in steps of 1000.
  required final pulumi.Input<int> rateLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rateLimit': rateLimit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rateLimit: pulumi.decodeInput(map['rateLimit'], pulumi.decodeInt),
    );
  }
}
