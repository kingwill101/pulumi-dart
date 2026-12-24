// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetLaunchTemplateConfigOverrideInstanceRequirementsAcceleratorTotalMemoryMib({
  /// The maximum amount of accelerator memory, in MiB. To specify no maximum limit, omit this parameter.
  final pulumi.Input<int?>? max,

  /// The minimum amount of accelerator memory, in MiB. To specify no minimum limit, omit this parameter.
  final pulumi.Input<int?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
    );
  }
}
