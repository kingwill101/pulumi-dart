// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OTLP Receiver.
class const OtlpReceiverResponse({
  /// OTLP GRPC endpoint definition. Example: 0.0.0.0:&lt;port&gt;.
  required final pulumi.Input<String> endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpoint': endpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
    );
  }
}
