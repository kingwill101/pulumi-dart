// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_cloud_passage_settings_authentication.dart';

class const FeedDetailsCloudPassageSettings({
  /// Info for username and secret based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsCloudPassageSettingsAuthentication?>?
  authentication,

  /// Event types filter for the events API.
  final pulumi.Input<List<String>?>? eventTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsCloudPassageSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'eventTypes': ?eventTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsCloudPassageSettingsAuthentication.fromMap,
      ),
      eventTypes: pulumi.decodeOptionalInput(
        map['eventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
