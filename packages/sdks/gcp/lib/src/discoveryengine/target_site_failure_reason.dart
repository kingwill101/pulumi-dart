// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_site_failure_reason_quota_failure.dart';

class const TargetSiteFailureReason({
  /// Site verification state indicating the ownership and validity.
  /// Structure is documented below.
  final pulumi.Input<TargetSiteFailureReasonQuotaFailure?>? quotaFailure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quotaFailure':
          ?pulumi.Input.mapOptionalInputValue<
            TargetSiteFailureReasonQuotaFailure,
            Map<String, dynamic>
          >(quotaFailure, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quotaFailure: pulumi.decodeOptionalObjectInput(
        map['quotaFailure'],
        TargetSiteFailureReasonQuotaFailure.fromMap,
      ),
    );
  }
}
