// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'preview_feature_rollout_operation_rollout_input.dart';

class const PreviewFeatureRolloutOperation({
  /// The input for the rollout operation.
  /// Structure is documented below.
  final pulumi.Input<PreviewFeatureRolloutOperationRolloutInput?>? rolloutInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rolloutInput':
          ?pulumi.Input.mapOptionalInputValue<
            PreviewFeatureRolloutOperationRolloutInput,
            Map<String, dynamic>
          >(rolloutInput, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rolloutInput: pulumi.decodeOptionalObjectInput(
        map['rolloutInput'],
        PreviewFeatureRolloutOperationRolloutInput.fromMap,
      ),
    );
  }
}
