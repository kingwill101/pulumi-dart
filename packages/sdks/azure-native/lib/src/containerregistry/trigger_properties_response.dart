// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'base_image_trigger_response.dart';
import 'source_trigger_response.dart';
import 'timer_trigger_response.dart';

/// The properties of a trigger.
class const TriggerPropertiesResponse({
  /// The trigger based on base image dependencies.
  final pulumi.Input<BaseImageTriggerResponse?>? baseImageTrigger,

  /// The collection of triggers based on source code repository.
  final pulumi.Input<List<SourceTriggerResponse>?>? sourceTriggers,

  /// The collection of timer triggers.
  final pulumi.Input<List<TimerTriggerResponse>?>? timerTriggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseImageTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            BaseImageTriggerResponse,
            Map<String, dynamic>
          >(baseImageTrigger, (value) => value.toMap()),
      'sourceTriggers':
          ?pulumi.Input.mapOptionalInputValue<
            List<SourceTriggerResponse>,
            List<Map<String, dynamic>>
          >(
            sourceTriggers,
            (value) =>
                pulumi.Input.encodeList<
                  SourceTriggerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timerTriggers':
          ?pulumi.Input.mapOptionalInputValue<
            List<TimerTriggerResponse>,
            List<Map<String, dynamic>>
          >(
            timerTriggers,
            (value) =>
                pulumi.Input.encodeList<
                  TimerTriggerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseImageTrigger: pulumi.decodeOptionalObjectInput(
        map['baseImageTrigger'],
        BaseImageTriggerResponse.fromMap,
      ),
      sourceTriggers: pulumi.decodeOptionalInput(
        map['sourceTriggers'],
        (value) =>
            pulumi.decodeObjectList(value, SourceTriggerResponse.fromMap),
      ),
      timerTriggers: pulumi.decodeOptionalInput(
        map['timerTriggers'],
        (value) => pulumi.decodeObjectList(value, TimerTriggerResponse.fromMap),
      ),
    );
  }
}
