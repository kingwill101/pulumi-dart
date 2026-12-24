// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceConvergeConfig({
  /// The interval to check if the desired state is reached `(ms|s)`. Defaults to `7s`.
  final pulumi.Input<String?>? delay,

  /// The timeout of the service to reach the desired state `(s|m)`. Defaults to `3m`
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'delay': ?delay, 'timeout': ?timeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delay: pulumi.decodeOptionalInput(map['delay'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
