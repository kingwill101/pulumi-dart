// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The helm deployment install options
class const HelmUpgradeOptionsResponse({
  /// The helm deployment atomic options
  final pulumi.Input<String?>? atomic,

  /// The helm deployment timeout options
  final pulumi.Input<String?>? timeout,

  /// The helm deployment wait options
  final pulumi.Input<String?>? wait,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'atomic': ?atomic,
      'timeout': ?timeout,
      'wait': ?wait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      atomic: pulumi.decodeOptionalInput(map['atomic'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      wait: pulumi.decodeOptionalInput(map['wait'], pulumi.decodeString),
    );
  }
}
