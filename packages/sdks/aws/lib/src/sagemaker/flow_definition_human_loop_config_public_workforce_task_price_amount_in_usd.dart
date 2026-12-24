// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowDefinitionHumanLoopConfigPublicWorkforceTaskPriceAmountInUsd({
  /// The fractional portion, in cents, of the amount. Valid value range between `0` and `99`.
  final pulumi.Input<int?>? cents,

  /// The whole number of dollars in the amount. Valid value range between `0` and `2`.
  final pulumi.Input<int?>? dollars,

  /// Fractions of a cent, in tenths. Valid value range between `0` and `9`.
  final pulumi.Input<int?>? tenthFractionsOfACent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cents': ?cents,
      'dollars': ?dollars,
      'tenthFractionsOfACent': ?tenthFractionsOfACent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cents: pulumi.decodeOptionalInput(map['cents'], pulumi.decodeInt),
      dollars: pulumi.decodeOptionalInput(map['dollars'], pulumi.decodeInt),
      tenthFractionsOfACent: pulumi.decodeOptionalInput(
        map['tenthFractionsOfACent'],
        pulumi.decodeInt,
      ),
    );
  }
}
