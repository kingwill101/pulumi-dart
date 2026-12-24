// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rosetta_net_pip_acknowledgment_of_receipt_settings_response.dart';
import 'rosetta_net_pip_activity_behavior_response.dart';

/// The integration account RosettaNet ProcessConfiguration activity settings.
class const RosettaNetPipActivitySettingsResponse({
  /// The RosettaNet ProcessConfiguration acknowledgement settings.
  required final pulumi.Input<
    RosettaNetPipAcknowledgmentOfReceiptSettingsResponse
  >
  acknowledgmentOfReceiptSettings,

  /// The RosettaNet ProcessConfiguration activity behavior.
  required final pulumi.Input<RosettaNetPipActivityBehaviorResponse>
  activityBehavior,

  /// The RosettaNet ProcessConfiguration activity type.
  required final pulumi.Input<String> activityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgmentOfReceiptSettings':
          pulumi.Input.mapInputValue<
            RosettaNetPipAcknowledgmentOfReceiptSettingsResponse,
            Map<String, dynamic>
          >(acknowledgmentOfReceiptSettings, (value) => value.toMap()),
      'activityBehavior':
          pulumi.Input.mapInputValue<
            RosettaNetPipActivityBehaviorResponse,
            Map<String, dynamic>
          >(activityBehavior, (value) => value.toMap()),
      'activityType': activityType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgmentOfReceiptSettings: pulumi.decodeObjectInput(
        map['acknowledgmentOfReceiptSettings'],
        RosettaNetPipAcknowledgmentOfReceiptSettingsResponse.fromMap,
      ),
      activityBehavior: pulumi.decodeObjectInput(
        map['activityBehavior'],
        RosettaNetPipActivityBehaviorResponse.fromMap,
      ),
      activityType: pulumi.decodeInput(
        map['activityType'],
        pulumi.decodeString,
      ),
    );
  }
}
