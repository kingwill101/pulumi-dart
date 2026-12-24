// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionEndpointThrottleConfig({
  /// Maximum request rate, in requests per second.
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
