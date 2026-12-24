// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encapsulates numeric value that can be either absolute or relative.
class const FixedOrPercentResponseComputeBeta({
  /// Absolute value of VM instances calculated based on the specific mode. - If the value is fixed, then the calculated value is equal to the fixed value. - If the value is a percent, then the calculated value is percent/100 * targetSize. For example, the calculated value of a 80% of a managed instance group with 150 instances would be (80/100 * 150) = 120 VM instances. If there is a remainder, the number is rounded.
  required final pulumi.Input<int> calculated,

  /// Specifies a fixed number of VM instances. This must be a positive integer.
  required final pulumi.Input<int> fixed,

  /// Specifies a percentage of instances between 0 to 100%, inclusive. For example, specify 80 for 80%.
  required final pulumi.Input<int> percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'calculated': calculated,
      'fixed': fixed,
      'percent': percent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      calculated: pulumi.decodeInput(map['calculated'], pulumi.decodeInt),
      fixed: pulumi.decodeInput(map['fixed'], pulumi.decodeInt),
      percent: pulumi.decodeInput(map['percent'], pulumi.decodeInt),
    );
  }
}
