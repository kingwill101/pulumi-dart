// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InferenceComponentSpecificationSchedulingConfigAvailabilityZoneBalance({
  /// How strictly the AZ balance constraint is enforced. Valid values: `PERMISSIVE`.
  required final pulumi.Input<String> enforcementMode,

  /// Maximum allowed difference in copy count between any two Availability Zones. Defaults to `0`, which the service applies but does not report, so the value stays absent from state unless configured.
  final pulumi.Input<int?>? maxImbalance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforcementMode': enforcementMode,
      'maxImbalance': ?maxImbalance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcementMode: pulumi.decodeInput(
        map['enforcementMode'],
        pulumi.decodeString,
      ),
      maxImbalance: pulumi.decodeOptionalInput(
        map['maxImbalance'],
        pulumi.decodeInt,
      ),
    );
  }
}
