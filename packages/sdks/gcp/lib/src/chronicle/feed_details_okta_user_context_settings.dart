// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_okta_user_context_settings_authentication.dart';

class const FeedDetailsOktaUserContextSettings({
  /// HTTP header based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsOktaUserContextSettingsAuthentication?>?
  authentication,

  /// API Hostname.
  final pulumi.Input<String?>? hostname,

  /// Manager id reference field.
  final pulumi.Input<String?>? managerIdReferenceField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsOktaUserContextSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'hostname': ?hostname,
      'managerIdReferenceField': ?managerIdReferenceField,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsOktaUserContextSettingsAuthentication.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      managerIdReferenceField: pulumi.decodeOptionalInput(
        map['managerIdReferenceField'],
        pulumi.decodeString,
      ),
    );
  }
}
