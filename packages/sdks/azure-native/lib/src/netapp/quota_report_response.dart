// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Quota report record properties
class const QuotaReportResponse({
  /// Flag to indicate whether the quota is derived from default quota.
  final pulumi.Input<bool?>? isDerivedQuota,

  /// Percentage of used size compared to total size.
  final pulumi.Input<double?>? percentageUsed,

  /// Specifies the total size limit in kibibytes for the user/group quota.
  final pulumi.Input<double?>? quotaLimitTotalInKiBs,

  /// Specifies the current usage in kibibytes for the user/group quota.
  final pulumi.Input<double?>? quotaLimitUsedInKiBs,

  /// UserID/GroupID/SID based on the quota target type. UserID and groupID can be found by running ‘id’ or ‘getent’ command for the user or group and SID can be found by running &lt;wmic useraccount where name='user-name' get sid&gt;
  final pulumi.Input<String?>? quotaTarget,

  /// Type of quota
  final pulumi.Input<String?>? quotaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDerivedQuota': ?isDerivedQuota,
      'percentageUsed': ?percentageUsed,
      'quotaLimitTotalInKiBs': ?quotaLimitTotalInKiBs,
      'quotaLimitUsedInKiBs': ?quotaLimitUsedInKiBs,
      'quotaTarget': ?quotaTarget,
      'quotaType': ?quotaType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDerivedQuota: pulumi.decodeOptionalInput(
        map['isDerivedQuota'],
        pulumi.decodeBool,
      ),
      percentageUsed: pulumi.decodeOptionalInput(
        map['percentageUsed'],
        pulumi.decodeNumber,
      ),
      quotaLimitTotalInKiBs: pulumi.decodeOptionalInput(
        map['quotaLimitTotalInKiBs'],
        pulumi.decodeNumber,
      ),
      quotaLimitUsedInKiBs: pulumi.decodeOptionalInput(
        map['quotaLimitUsedInKiBs'],
        pulumi.decodeNumber,
      ),
      quotaTarget: pulumi.decodeOptionalInput(
        map['quotaTarget'],
        pulumi.decodeString,
      ),
      quotaType: pulumi.decodeOptionalInput(
        map['quotaType'],
        pulumi.decodeString,
      ),
    );
  }
}
