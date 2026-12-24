// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The leaf certificate configuration.
class const LeafCertificateConfigurationResponse({
  /// The validity period in days.
  required final pulumi.Input<int> validityPeriodInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'validityPeriodInDays': validityPeriodInDays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validityPeriodInDays: pulumi.decodeInput(
        map['validityPeriodInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
