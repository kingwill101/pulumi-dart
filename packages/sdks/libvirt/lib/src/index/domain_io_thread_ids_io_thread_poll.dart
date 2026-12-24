// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainIoThreadIDsIoThreadPoll({
  /// Sets the policy for growing the I/O thread's polling behavior.
  final pulumi.Input<double?>? grow,

  /// Configures the maximum polling rate for the I/O thread.
  final pulumi.Input<double?>? max,

  /// Sets the policy for shrinking the I/O thread's polling behavior.
  final pulumi.Input<double?>? shrink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'grow': ?grow, 'max': ?max, 'shrink': ?shrink};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grow: pulumi.decodeOptionalInput(map['grow'], pulumi.decodeNumber),
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeNumber),
      shrink: pulumi.decodeOptionalInput(map['shrink'], pulumi.decodeNumber),
    );
  }
}
