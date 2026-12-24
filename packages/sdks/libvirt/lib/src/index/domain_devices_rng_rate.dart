// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesRngRate({
  /// Sets the rate of bytes per time unit for the random number generator.
  required final pulumi.Input<double> bytes,

  /// Defines the period duration for the rate settings of the random number generator.
  final pulumi.Input<double?>? period,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bytes': bytes, 'period': ?period};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytes: pulumi.decodeInput(map['bytes'], pulumi.decodeNumber),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeNumber),
    );
  }
}
