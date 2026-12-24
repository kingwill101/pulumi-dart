// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The config for email alert.
class const GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigEmailAlertConfigResponse({
  /// The email addresses to send the alert.
  required final pulumi.Input<List<String>> userEmails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userEmails': userEmails};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userEmails: pulumi.decodeInput(
        map['userEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
