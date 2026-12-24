// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_dummy_log_type_settings_authentication.dart';

class const FeedDetailsDummyLogTypeSettings({
  /// Full API Endpoint.
  final pulumi.Input<String?>? apiEndpoint,

  /// HTTP header based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsDummyLogTypeSettingsAuthentication?>?
  authentication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEndpoint': ?apiEndpoint,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsDummyLogTypeSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEndpoint: pulumi.decodeOptionalInput(
        map['apiEndpoint'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsDummyLogTypeSettingsAuthentication.fromMap,
      ),
    );
  }
}
