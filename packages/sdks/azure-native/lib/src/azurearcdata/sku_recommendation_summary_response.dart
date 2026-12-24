// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU recommendation summary.
class const SkuRecommendationSummaryResponse({
  /// Number of blocker issues to fix before migrating this database to the target platform.
  final pulumi.Input<int?>? numOfBlockerIssues,

  /// The target recommendation Status for this database.
  final pulumi.Input<String?>? recommendationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numOfBlockerIssues': ?numOfBlockerIssues,
      'recommendationStatus': ?recommendationStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numOfBlockerIssues: pulumi.decodeOptionalInput(
        map['numOfBlockerIssues'],
        pulumi.decodeInt,
      ),
      recommendationStatus: pulumi.decodeOptionalInput(
        map['recommendationStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
