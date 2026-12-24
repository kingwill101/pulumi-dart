// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotAuthSettingsTwitter({
  /// The OAuth 1.0a consumer key of the Twitter application used for sign-in.
  required final pulumi.Input<String> consumerKey,

  /// The OAuth 1.0a consumer secret of the Twitter application used for sign-in. Cannot be specified with `consumerSecretSettingName`.
  final pulumi.Input<String?>? consumerSecret,

  /// The app setting name that contains the OAuth 1.0a consumer secret of the Twitter application used for sign-in. Cannot be specified with `consumerSecret`.
  final pulumi.Input<String?>? consumerSecretSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerKey': consumerKey,
      'consumerSecret': ?consumerSecret,
      'consumerSecretSettingName': ?consumerSecretSettingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerKey: pulumi.decodeInput(map['consumerKey'], pulumi.decodeString),
      consumerSecret: pulumi.decodeOptionalInput(
        map['consumerSecret'],
        pulumi.decodeString,
      ),
      consumerSecretSettingName: pulumi.decodeOptionalInput(
        map['consumerSecretSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
