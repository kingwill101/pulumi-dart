// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rollout_properties.dart';

/// {@template pulumi_providerhub_custom_rollout_args_doc}
/// The set of arguments for CustomRollout.
/// {@endtemplate}
/// {@macro pulumi_providerhub_custom_rollout_args_doc}
class const CustomRolloutArgs({
  /// Properties of the rollout.
  required final pulumi.Input<CustomRolloutProperties> properties,

  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,

  /// The rollout name.
  final pulumi.Input<String?>? rolloutName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            CustomRolloutProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerNamespace': providerNamespace,
      'rolloutName': ?rolloutName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeObjectInput(
        map['properties'],
        CustomRolloutProperties.fromMap,
      ),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
      rolloutName: pulumi.decodeOptionalInput(
        map['rolloutName'],
        pulumi.decodeString,
      ),
    );
  }
}
