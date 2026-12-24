// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_netskope_alert_v2_settings_authentication_header_key_value.dart';

class const FeedDetailsNetskopeAlertV2SettingsAuthentication({
  /// Header key-value pairs.
  /// Structure is documented below.
  final pulumi.Input<
    List<FeedDetailsNetskopeAlertV2SettingsAuthenticationHeaderKeyValue>?
  >?
  headerKeyValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerKeyValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FeedDetailsNetskopeAlertV2SettingsAuthenticationHeaderKeyValue
            >,
            List<Map<String, dynamic>>
          >(
            headerKeyValues,
            (value) =>
                pulumi.Input.encodeList<
                  FeedDetailsNetskopeAlertV2SettingsAuthenticationHeaderKeyValue,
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
          FeedDetailsNetskopeAlertV2SettingsAuthenticationHeaderKeyValue
              .fromMap,
        ),
      ),
    );
  }
}
