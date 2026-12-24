// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_stage_target_channel_target_info.dart';
import 'plan_stage_target_contact_target_info.dart';

class const PlanStageTarget({
  /// A configuration block for specifying information about the contact channel that Incident Manager engages. See Channel Target Info for more details.
  final pulumi.Input<PlanStageTargetChannelTargetInfo?>? channelTargetInfo,

  /// A configuration block for specifying information about the contact that Incident Manager engages. See Contact Target Info for more details.
  final pulumi.Input<PlanStageTargetContactTargetInfo?>? contactTargetInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelTargetInfo':
          ?pulumi.Input.mapOptionalInputValue<
            PlanStageTargetChannelTargetInfo,
            Map<String, dynamic>
          >(channelTargetInfo, (value) => value.toMap()),
      'contactTargetInfo':
          ?pulumi.Input.mapOptionalInputValue<
            PlanStageTargetContactTargetInfo,
            Map<String, dynamic>
          >(contactTargetInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelTargetInfo: pulumi.decodeOptionalObjectInput(
        map['channelTargetInfo'],
        PlanStageTargetChannelTargetInfo.fromMap,
      ),
      contactTargetInfo: pulumi.decodeOptionalObjectInput(
        map['contactTargetInfo'],
        PlanStageTargetContactTargetInfo.fromMap,
      ),
    );
  }
}
