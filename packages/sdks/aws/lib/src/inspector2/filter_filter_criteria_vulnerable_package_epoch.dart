// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FilterFilterCriteriaVulnerablePackageEpoch({
  /// (Optional) Lower bound of the range, inclusive.
  required final pulumi.Input<double> lowerInclusive,

  /// (Optional) Upper bound of the range, inclusive.
  required final pulumi.Input<double> upperInclusive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lowerInclusive': lowerInclusive,
      'upperInclusive': upperInclusive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lowerInclusive: pulumi.decodeInput(
        map['lowerInclusive'],
        pulumi.decodeNumber,
      ),
      upperInclusive: pulumi.decodeInput(
        map['upperInclusive'],
        pulumi.decodeNumber,
      ),
    );
  }
}
