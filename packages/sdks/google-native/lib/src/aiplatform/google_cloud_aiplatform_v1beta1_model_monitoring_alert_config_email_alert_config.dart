// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The config for email alert.
class const GoogleCloudAiplatformV1beta1ModelMonitoringAlertConfigEmailAlertConfig({
  /// The email addresses to send the alert.
  final pulumi.Input<List<String>?>? userEmails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userEmails': ?userEmails};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userEmails: pulumi.decodeOptionalInput(
        map['userEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
