// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains informations about the security report results.
class const GoogleCloudApigeeV1SecurityReportResultMetadataResponse({
  /// Expire_time is set to 7 days after report creation. Query result will be unaccessable after this time. Example: "2021-05-04T13:38:52-07:00"
  required final pulumi.Input<String> expires,

  /// Self link of the query results. Example: `/organizations/myorg/environments/myenv/securityReports/9cfc0d85-0f30-46d6-ae6f-318d0cb961bd/result` or following format if query is running at host level: `/organizations/myorg/hostSecurityReports/9cfc0d85-0f30-46d6-ae6f-318d0cb961bd/result`
  required final pulumi.Input<String> self,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expires': expires, 'self': self};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expires: pulumi.decodeInput(map['expires'], pulumi.decodeString),
      self: pulumi.decodeInput(map['self'], pulumi.decodeString),
    );
  }
}
