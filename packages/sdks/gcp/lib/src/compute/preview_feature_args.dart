// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'preview_feature_rollout_operation.dart';

/// {@template pulumi_compute_preview_feature_preview_feature_args_doc}
/// The set of arguments for PreviewFeature.
/// {@endtemplate}
/// {@macro pulumi_compute_preview_feature_preview_feature_args_doc}
class const PreviewFeatureArgs({
  /// The activation status of the preview feature.
  /// Possible values are: `ENABLED`, `ACTIVATION_STATE_UNSPECIFIED`.
  required final pulumi.Input<String> activationStatus,

  /// The name of the preview feature.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The rollout operation of the feature.
  /// Structure is documented below.
  final pulumi.Input<PreviewFeatureRolloutOperation?>? rolloutOperation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationStatus': activationStatus,
      'name': ?name,
      'project': ?project,
      'rolloutOperation':
          ?pulumi.Input.mapOptionalInputValue<
            PreviewFeatureRolloutOperation,
            Map<String, dynamic>
          >(rolloutOperation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationStatus: pulumi.decodeInput(
        map['activationStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rolloutOperation: pulumi.decodeOptionalObjectInput(
        map['rolloutOperation'],
        PreviewFeatureRolloutOperation.fromMap,
      ),
    );
  }
}
