// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination_state_timeline_state.dart';

class const DestinationStateTimeline({
  /// (Output)
  /// The state and activation time details of the resource state.
  /// Structure is documented below.
  final pulumi.Input<List<DestinationStateTimelineState>?>? states,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'states':
          ?pulumi.Input.mapOptionalInputValue<
            List<DestinationStateTimelineState>,
            List<Map<String, dynamic>>
          >(
            states,
            (value) =>
                pulumi.Input.encodeList<
                  DestinationStateTimelineState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      states: pulumi.decodeOptionalInput(
        map['states'],
        (value) => pulumi.decodeObjectList(
          value,
          DestinationStateTimelineState.fromMap,
        ),
      ),
    );
  }
}
