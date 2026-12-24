// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_plan_stage_target_channel_target_info.dart';
import 'get_plan_stage_target_contact_target_info.dart';

class const GetPlanStageTarget({
  required final pulumi.Input<List<GetPlanStageTargetChannelTargetInfo>>
  channelTargetInfos,
  required final pulumi.Input<List<GetPlanStageTargetContactTargetInfo>>
  contactTargetInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelTargetInfos':
          pulumi.Input.mapInputValue<
            List<GetPlanStageTargetChannelTargetInfo>,
            List<Map<String, dynamic>>
          >(
            channelTargetInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetPlanStageTargetChannelTargetInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'contactTargetInfos':
          pulumi.Input.mapInputValue<
            List<GetPlanStageTargetContactTargetInfo>,
            List<Map<String, dynamic>>
          >(
            contactTargetInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetPlanStageTargetContactTargetInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelTargetInfos: pulumi.decodeInput(
        map['channelTargetInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPlanStageTargetChannelTargetInfo.fromMap,
        ),
      ),
      contactTargetInfos: pulumi.decodeInput(
        map['contactTargetInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPlanStageTargetContactTargetInfo.fromMap,
        ),
      ),
    );
  }
}
