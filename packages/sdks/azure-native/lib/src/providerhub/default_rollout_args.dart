// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_rollout_properties.dart';

/// {@template pulumi_providerhub_default_rollout_args_doc}
/// The set of arguments for DefaultRollout.
/// {@endtemplate}
/// {@macro pulumi_providerhub_default_rollout_args_doc}
class const DefaultRolloutArgs({
  /// Properties of the rollout.
  final pulumi.Input<DefaultRolloutProperties?>? properties,

  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,

  /// The rollout name.
  final pulumi.Input<String?>? rolloutName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerNamespace': providerNamespace,
      'rolloutName': ?rolloutName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DefaultRolloutProperties.fromMap,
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
