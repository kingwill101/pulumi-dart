// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_imperva_waf_settings_authentication.dart';

class const FeedDetailsImpervaWafSettings({
  /// HTTP header based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsImpervaWafSettingsAuthentication?>?
  authentication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsImpervaWafSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsImpervaWafSettingsAuthentication.fromMap,
      ),
    );
  }
}
