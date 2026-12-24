// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rosetta_net_pip_acknowledgment_of_receipt_settings.dart';
import 'rosetta_net_pip_activity_behavior.dart';
import 'rosetta_net_pip_activity_type.dart';

/// The integration account RosettaNet ProcessConfiguration activity settings.
class const RosettaNetPipActivitySettings({
  /// The RosettaNet ProcessConfiguration acknowledgement settings.
  required final pulumi.Input<RosettaNetPipAcknowledgmentOfReceiptSettings>
  acknowledgmentOfReceiptSettings,

  /// The RosettaNet ProcessConfiguration activity behavior.
  required final pulumi.Input<RosettaNetPipActivityBehavior> activityBehavior,

  /// The RosettaNet ProcessConfiguration activity type.
  required final pulumi.Input<RosettaNetPipActivityType> activityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgmentOfReceiptSettings':
          pulumi.Input.mapInputValue<
            RosettaNetPipAcknowledgmentOfReceiptSettings,
            Map<String, dynamic>
          >(acknowledgmentOfReceiptSettings, (value) => value.toMap()),
      'activityBehavior':
          pulumi.Input.mapInputValue<
            RosettaNetPipActivityBehavior,
            Map<String, dynamic>
          >(activityBehavior, (value) => value.toMap()),
      'activityType':
          pulumi.Input.mapInputValue<RosettaNetPipActivityType, String>(
            activityType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgmentOfReceiptSettings: pulumi.decodeObjectInput(
        map['acknowledgmentOfReceiptSettings'],
        RosettaNetPipAcknowledgmentOfReceiptSettings.fromMap,
      ),
      activityBehavior: pulumi.decodeObjectInput(
        map['activityBehavior'],
        RosettaNetPipActivityBehavior.fromMap,
      ),
      activityType: pulumi.decodeEnumInput(
        map['activityType'],
        RosettaNetPipActivityType.fromValue,
      ),
    );
  }
}
