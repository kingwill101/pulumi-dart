// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_proofpoint_on_demand_settings_authentication_header_key_value.dart';

class const FeedDetailsProofpointOnDemandSettingsAuthentication({
  /// Header key-value pairs.
  /// Structure is documented below.
  final pulumi.Input<
    List<FeedDetailsProofpointOnDemandSettingsAuthenticationHeaderKeyValue>?
  >?
  headerKeyValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerKeyValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FeedDetailsProofpointOnDemandSettingsAuthenticationHeaderKeyValue
            >,
            List<Map<String, dynamic>>
          >(
            headerKeyValues,
            (value) =>
                pulumi.Input.encodeList<
                  FeedDetailsProofpointOnDemandSettingsAuthenticationHeaderKeyValue,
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
          FeedDetailsProofpointOnDemandSettingsAuthenticationHeaderKeyValue
              .fromMap,
        ),
      ),
    );
  }
}
