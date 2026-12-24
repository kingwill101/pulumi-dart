// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RiskConfigurationAccountTakeoverRiskConfigurationNotifyConfigurationNoActionEmail({
  /// The email HTML body.
  required final pulumi.Input<String> htmlBody,

  /// The email subject.
  required final pulumi.Input<String> subject,

  /// The email text body.
  required final pulumi.Input<String> textBody,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'htmlBody': htmlBody,
      'subject': subject,
      'textBody': textBody,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      htmlBody: pulumi.decodeInput(map['htmlBody'], pulumi.decodeString),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      textBody: pulumi.decodeInput(map['textBody'], pulumi.decodeString),
    );
  }
}
