// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providerhub_get_default_rollout_args_doc}
/// Arguments for getDefaultRollout.
/// {@endtemplate}
/// {@macro pulumi_providerhub_get_default_rollout_args_doc}
class const GetDefaultRolloutArgs({
  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,

  /// The rollout name.
  required final pulumi.Input<String> rolloutName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'providerNamespace': providerNamespace,
      'rolloutName': rolloutName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
      rolloutName: pulumi.decodeInput(map['rolloutName'], pulumi.decodeString),
    );
  }
}
