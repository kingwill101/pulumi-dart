// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInsightsPathFilterAtDestinationDestinationPortRange({
  /// The first port in the range.
  final pulumi.Input<int?>? fromPort,

  /// The last port in the range.
  final pulumi.Input<int?>? toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fromPort': ?fromPort, 'toPort': ?toPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromPort: pulumi.decodeOptionalInput(map['fromPort'], pulumi.decodeInt),
      toPort: pulumi.decodeOptionalInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
