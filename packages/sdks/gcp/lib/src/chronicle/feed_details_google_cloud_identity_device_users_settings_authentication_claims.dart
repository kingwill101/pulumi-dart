// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsGoogleCloudIdentityDeviceUsersSettingsAuthenticationClaims({
  /// Audience.
  final pulumi.Input<String?>? audience,

  /// Issuer. Usually the client_id.
  final pulumi.Input<String?>? issuer,

  /// Subject. Usually the email.
  final pulumi.Input<String?>? subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'issuer': ?issuer,
      'subject': ?subject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
    );
  }
}
