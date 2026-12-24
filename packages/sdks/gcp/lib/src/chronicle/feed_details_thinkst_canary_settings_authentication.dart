// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_thinkst_canary_settings_authentication_header_key_value.dart';

class const FeedDetailsThinkstCanarySettingsAuthentication({
  /// Header key-value pairs.
  /// Structure is documented below.
  final pulumi.Input<
    List<FeedDetailsThinkstCanarySettingsAuthenticationHeaderKeyValue>?
  >?
  headerKeyValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerKeyValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<FeedDetailsThinkstCanarySettingsAuthenticationHeaderKeyValue>,
            List<Map<String, dynamic>>
          >(
            headerKeyValues,
            (value) =>
                pulumi.Input.encodeList<
                  FeedDetailsThinkstCanarySettingsAuthenticationHeaderKeyValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerKeyValues: pulumi.decodeOptionalInput(
        map['headerKeyValues'],
        (value) => pulumi.decodeObjectList(
          value,
          FeedDetailsThinkstCanarySettingsAuthenticationHeaderKeyValue.fromMap,
        ),
      ),
    );
  }
}
