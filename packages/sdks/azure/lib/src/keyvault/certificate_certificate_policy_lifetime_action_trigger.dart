// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificatePolicyLifetimeActionTrigger({
  /// The number of days before the Certificate expires that the action associated with this Trigger should run. Conflicts with `lifetimePercentage`.
  final pulumi.Input<int?>? daysBeforeExpiry,

  /// The percentage at which during the Certificates Lifetime the action associated with this Trigger should run. Conflicts with `daysBeforeExpiry`.
  final pulumi.Input<int?>? lifetimePercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysBeforeExpiry': ?daysBeforeExpiry,
      'lifetimePercentage': ?lifetimePercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysBeforeExpiry: pulumi.decodeOptionalInput(
        map['daysBeforeExpiry'],
        pulumi.decodeInt,
      ),
      lifetimePercentage: pulumi.decodeOptionalInput(
        map['lifetimePercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
