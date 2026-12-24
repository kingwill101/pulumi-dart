// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_pan_ioc_settings_authentication.dart';

class const FeedDetailsPanIocSettings({
  /// HTTP header based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsPanIocSettingsAuthentication?>? authentication,

  /// PAN IOC feed name.
  final pulumi.Input<String?>? feed,

  /// PAN IOC feed ID.
  final pulumi.Input<String?>? feedId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsPanIocSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'feed': ?feed,
      'feedId': ?feedId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsPanIocSettingsAuthentication.fromMap,
      ),
      feed: pulumi.decodeOptionalInput(map['feed'], pulumi.decodeString),
      feedId: pulumi.decodeOptionalInput(map['feedId'], pulumi.decodeString),
    );
  }
}
