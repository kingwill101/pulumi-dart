// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The daily volume cap for ingestion.
class const WorkspaceCappingResponse({
  /// The workspace daily quota for ingestion.
  final pulumi.Input<double?>? dailyQuotaGb,

  /// The status of data ingestion for this workspace.
  required final pulumi.Input<String> dataIngestionStatus,

  /// The time when the quota will be rest.
  required final pulumi.Input<String> quotaNextResetTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyQuotaGb': ?dailyQuotaGb,
      'dataIngestionStatus': dataIngestionStatus,
      'quotaNextResetTime': quotaNextResetTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyQuotaGb: pulumi.decodeOptionalInput(
        map['dailyQuotaGb'],
        pulumi.decodeNumber,
      ),
      dataIngestionStatus: pulumi.decodeInput(
        map['dataIngestionStatus'],
        pulumi.decodeString,
      ),
      quotaNextResetTime: pulumi.decodeInput(
        map['quotaNextResetTime'],
        pulumi.decodeString,
      ),
    );
  }
}
