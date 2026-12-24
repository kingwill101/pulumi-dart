// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_proofpoint_mail_settings_authentication.dart';

class const FeedDetailsProofpointMailSettings({
  /// Info for username and secret based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsProofpointMailSettingsAuthentication?>?
  authentication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsProofpointMailSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsProofpointMailSettingsAuthentication.fromMap,
      ),
    );
  }
}
