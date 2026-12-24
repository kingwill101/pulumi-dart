// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The overview of the compliance result for one report.
class const OverviewStatusResponse({
  /// The count of all failed control.
  required final pulumi.Input<int> failedCount,

  /// The count of all manual control.
  required final pulumi.Input<int> manualCount,

  /// The count of all not applicable control.
  required final pulumi.Input<int> notApplicableCount,

  /// The count of all passed control.
  required final pulumi.Input<int> passedCount,

  /// The count of all pending for approval control.
  required final pulumi.Input<int> pendingCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failedCount': failedCount,
      'manualCount': manualCount,
      'notApplicableCount': notApplicableCount,
      'passedCount': passedCount,
      'pendingCount': pendingCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedCount: pulumi.decodeInput(map['failedCount'], pulumi.decodeInt),
      manualCount: pulumi.decodeInput(map['manualCount'], pulumi.decodeInt),
      notApplicableCount: pulumi.decodeInput(
        map['notApplicableCount'],
        pulumi.decodeInt,
      ),
      passedCount: pulumi.decodeInput(map['passedCount'], pulumi.decodeInt),
      pendingCount: pulumi.decodeInput(map['pendingCount'], pulumi.decodeInt),
    );
  }
}
