// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotAuthSettingsV2TwitterV2({
  /// The OAuth 1.0a consumer key of the Twitter application used for sign-in.
  required final pulumi.Input<String> consumerKey,

  /// The app setting name that contains the OAuth 1.0a consumer secret of the Twitter application used for sign-in.
  ///
  /// &gt; **Note:** A setting with this name must exist in `appSettings` to function correctly.
  required final pulumi.Input<String> consumerSecretSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerKey': consumerKey,
      'consumerSecretSettingName': consumerSecretSettingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerKey: pulumi.decodeInput(map['consumerKey'], pulumi.decodeString),
      consumerSecretSettingName: pulumi.decodeInput(
        map['consumerSecretSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
