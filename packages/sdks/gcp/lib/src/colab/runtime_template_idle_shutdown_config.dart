// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuntimeTemplateIdleShutdownConfig({
  /// The duration after which the runtime is automatically shut down. An input of 0s disables the idle shutdown feature, and a valid range is [10m, 24h].
  final pulumi.Input<String?>? idleTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'idleTimeout': ?idleTimeout};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleTimeout: pulumi.decodeOptionalInput(
        map['idleTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
