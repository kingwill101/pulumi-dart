// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_state_state.dart';

class const FeatureState({
  /// (Output)
  /// Output only. The "running state" of the Feature in this Hub.
  /// Structure is documented below.
  final pulumi.Input<List<FeatureStateState>?>? states,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'states':
          ?pulumi.Input.mapOptionalInputValue<
            List<FeatureStateState>,
            List<Map<String, dynamic>>
          >(
            states,
            (value) =>
                pulumi.Input.encodeList<
                  FeatureStateState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      states: pulumi.decodeOptionalInput(
        map['states'],
        (value) => pulumi.decodeObjectList(value, FeatureStateState.fromMap),
      ),
    );
  }
}
