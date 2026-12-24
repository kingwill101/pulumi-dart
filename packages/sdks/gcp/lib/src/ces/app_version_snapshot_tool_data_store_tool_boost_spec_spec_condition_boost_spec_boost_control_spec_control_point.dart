// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotToolDataStoreToolBoostSpecSpecConditionBoostSpecBoostControlSpecControlPoint({
  /// (Output)
  /// Can be one of:
  /// 1. The numerical field value.
  /// 2. The duration spec for freshness:
  /// The value must be formatted as an XSD `dayTimeDuration` value (a
  /// restricted subset of an ISO 8601 duration value). The pattern for
  /// this is: `nDnM]`.
  final pulumi.Input<String?>? attributeValue,

  /// (Output)
  /// The value between -1 to 1 by which to boost the score if the
  /// attributeValue evaluates to the value specified above.
  final pulumi.Input<double?>? boostAmount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeValue': ?attributeValue,
      'boostAmount': ?boostAmount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeValue: pulumi.decodeOptionalInput(
        map['attributeValue'],
        pulumi.decodeString,
      ),
      boostAmount: pulumi.decodeOptionalInput(
        map['boostAmount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
