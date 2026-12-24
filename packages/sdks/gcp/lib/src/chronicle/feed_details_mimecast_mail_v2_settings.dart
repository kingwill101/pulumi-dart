// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_mimecast_mail_v2_settings_auth_credentials.dart';

class const FeedDetailsMimecastMailV2Settings({
  /// OAuth 2.0 client credentials grant. See https://tools.ietf.org/html/rfc6749.
  /// NEXT TAG: 3
  final pulumi.Input<FeedDetailsMimecastMailV2SettingsAuthCredentials?>?
  authCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsMimecastMailV2SettingsAuthCredentials,
            Map<String, dynamic>
          >(authCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCredentials: pulumi.decodeOptionalObjectInput(
        map['authCredentials'],
        FeedDetailsMimecastMailV2SettingsAuthCredentials.fromMap,
      ),
    );
  }
}
