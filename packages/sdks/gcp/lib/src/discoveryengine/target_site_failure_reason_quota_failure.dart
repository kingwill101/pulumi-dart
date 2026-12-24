// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TargetSiteFailureReasonQuotaFailure({
  /// This number is an estimation on how much total quota this project
  /// needs to successfully complete indexing.
  final pulumi.Input<int?>? totalRequiredQuota,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'totalRequiredQuota': ?totalRequiredQuota};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      totalRequiredQuota: pulumi.decodeOptionalInput(
        map['totalRequiredQuota'],
        pulumi.decodeInt,
      ),
    );
  }
}
