// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encapsulates numeric value that can be either absolute or relative.
class const FixedOrPercentComputeBeta({
  /// Specifies a fixed number of VM instances. This must be a positive integer.
  final pulumi.Input<int?>? fixed,

  /// Specifies a percentage of instances between 0 to 100%, inclusive. For example, specify 80 for 80%.
  final pulumi.Input<int?>? percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fixed': ?fixed, 'percent': ?percent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixed: pulumi.decodeOptionalInput(map['fixed'], pulumi.decodeInt),
      percent: pulumi.decodeOptionalInput(map['percent'], pulumi.decodeInt),
    );
  }
}
