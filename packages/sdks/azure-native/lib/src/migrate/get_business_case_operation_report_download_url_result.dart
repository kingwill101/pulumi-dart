// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBusinessCaseOperationReportDownloadUrl.
class const GetBusinessCaseOperationReportDownloadUrlResult({
  /// Hyperlink to download report.
  final String? businessCaseReportUrl,

  /// Expiry date of download url.
  final String? expirationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessCaseReportUrl': ?businessCaseReportUrl,
      'expirationTime': ?expirationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessCaseReportUrl: pulumi.decodeOptional(
        map['businessCaseReportUrl'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
