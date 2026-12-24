// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsGoogleCloudIdentityDeviceUsersSettingsAuthenticationRsCredentials({
  /// Private key in PEM format.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? privateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privateKey': ?privateKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
    );
  }
}
