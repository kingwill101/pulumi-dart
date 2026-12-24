// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_mandiant_ioc_settings_authentication.dart';

class const FeedDetailsMandiantIocSettings({
  /// HTTP header based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsMandiantIocSettingsAuthentication?>?
  authentication,

  /// time since when to start fetching the IOCs
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsMandiantIocSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsMandiantIocSettingsAuthentication.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
