// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_enabled_standards_standards_subscription_standards_status_reason.dart';

class const GetEnabledStandardsStandardsSubscription({
  /// ARN of the standard.
  required final pulumi.Input<String> standardsArn,

  /// Whether you can retrieve information about and configure individual controls that apply to the standard. Valid values: `READY_FOR_UPDATES`, `NOT_READY_FOR_UPDATES`.
  required final pulumi.Input<String> standardsControlsUpdatable,

  /// Key-value map of input for the standard.
  required final pulumi.Input<Map<String, String>> standardsInputs,

  /// Status of your subscription to the standard. Valid values: `PENDING`, `READY`, `FAILED`, `DELETING`, `INCOMPLETE`.
  required final pulumi.Input<String> standardsStatus,

  /// Reason for the current status. See below for details.
  required final pulumi.Input<
    List<GetEnabledStandardsStandardsSubscriptionStandardsStatusReason>
  >
  standardsStatusReasons,

  /// ARN of the resource that represents your subscription to the standard.
  required final pulumi.Input<String> standardsSubscriptionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'standardsArn': standardsArn,
      'standardsControlsUpdatable': standardsControlsUpdatable,
      'standardsInputs': standardsInputs,
      'standardsStatus': standardsStatus,
      'standardsStatusReasons':
          pulumi.Input.mapInputValue<
            List<GetEnabledStandardsStandardsSubscriptionStandardsStatusReason>,
            List<Map<String, dynamic>>
          >(
            standardsStatusReasons,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnabledStandardsStandardsSubscriptionStandardsStatusReason,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'standardsSubscriptionArn': standardsSubscriptionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      standardsArn: pulumi.decodeInput(
        map['standardsArn'],
        pulumi.decodeString,
      ),
      standardsControlsUpdatable: pulumi.decodeInput(
        map['standardsControlsUpdatable'],
        pulumi.decodeString,
      ),
      standardsInputs: pulumi.decodeInput(
        map['standardsInputs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      standardsStatus: pulumi.decodeInput(
        map['standardsStatus'],
        pulumi.decodeString,
      ),
      standardsStatusReasons: pulumi.decodeInput(
        map['standardsStatusReasons'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnabledStandardsStandardsSubscriptionStandardsStatusReason.fromMap,
        ),
      ),
      standardsSubscriptionArn: pulumi.decodeInput(
        map['standardsSubscriptionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
