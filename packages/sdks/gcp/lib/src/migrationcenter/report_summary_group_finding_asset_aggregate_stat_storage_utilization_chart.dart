// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportSummaryGroupFindingAssetAggregateStatStorageUtilizationChart({
  /// (Output)
  /// Aggregate value which falls into the "Free" bucket.
  final pulumi.Input<String?>? free,

  /// (Output)
  /// Aggregate value which falls into the "Used" bucket.
  final pulumi.Input<String?>? used,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'free': ?free, 'used': ?used};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      free: pulumi.decodeOptionalInput(map['free'], pulumi.decodeString),
      used: pulumi.decodeOptionalInput(map['used'], pulumi.decodeString),
    );
  }
}
