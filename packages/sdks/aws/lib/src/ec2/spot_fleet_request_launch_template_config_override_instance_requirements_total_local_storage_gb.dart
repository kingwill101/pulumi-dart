// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpotFleetRequestLaunchTemplateConfigOverrideInstanceRequirementsTotalLocalStorageGb({
  /// Maximum. May be a decimal number, e.g. `0.5`.
  final pulumi.Input<double?>? max,

  /// Minimum. May be a decimal number, e.g. `0.5`.
  final pulumi.Input<double?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeNumber),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeNumber),
    );
  }
}
