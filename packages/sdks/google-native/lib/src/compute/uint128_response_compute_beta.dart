// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Uint128ResponseComputeBeta({
  required final pulumi.Input<String> high,
  required final pulumi.Input<String> low,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'high': high, 'low': low};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      high: pulumi.decodeInput(map['high'], pulumi.decodeString),
      low: pulumi.decodeInput(map['low'], pulumi.decodeString),
    );
  }
}
