// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesSmm({
  /// Configures the state of the SMM feature, indicating whether it is active.
  final pulumi.Input<String?>? state,

  /// Configures the Memory Type Range Register (MTRR) for SMM, providing control over memory regions.
  final pulumi.Input<double?>? tseg,

  /// Sets the unit of the TSEG (Trusted Secure Environment Group) size for SMM configuration.
  final pulumi.Input<String?>? tsegUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state': ?state,
      'tseg': ?tseg,
      'tsegUnit': ?tsegUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tseg: pulumi.decodeOptionalInput(map['tseg'], pulumi.decodeNumber),
      tsegUnit: pulumi.decodeOptionalInput(
        map['tsegUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
