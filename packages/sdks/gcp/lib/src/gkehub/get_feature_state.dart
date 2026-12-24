// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_state_state.dart';

class const GetFeatureState({
  /// Output only. The "running state" of the Feature in this Hub.
  required final pulumi.Input<List<GetFeatureStateState>> states,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'states':
          pulumi.Input.mapInputValue<
            List<GetFeatureStateState>,
            List<Map<String, dynamic>>
          >(
            states,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureStateState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      states: pulumi.decodeInput(
        map['states'],
        (value) => pulumi.decodeObjectList(value, GetFeatureStateState.fromMap),
      ),
    );
  }
}
