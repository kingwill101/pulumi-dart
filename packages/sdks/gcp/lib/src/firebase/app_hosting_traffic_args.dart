// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_hosting_traffic_rollout_policy.dart';
import 'app_hosting_traffic_target.dart';

/// {@template pulumi_firebase_app_hosting_traffic_app_hosting_traffic_args_doc}
/// The set of arguments for AppHostingTraffic.
/// {@endtemplate}
/// {@macro pulumi_firebase_app_hosting_traffic_app_hosting_traffic_args_doc}
class const AppHostingTrafficArgs({
  /// Id of the backend that this Traffic config applies to
  required final pulumi.Input<String> backend,

  /// The location the Backend that this Traffic config applies to
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The policy for how builds and rollouts are triggered and rolled out.
  /// Structure is documented below.
  final pulumi.Input<AppHostingTrafficRolloutPolicy?>? rolloutPolicy,

  /// Set to manually control the desired traffic for the backend. This will
  /// cause current to eventually match this value. The percentages must add
  /// up to 100.
  /// Structure is documented below.
  final pulumi.Input<AppHostingTrafficTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backend': backend,
      'location': location,
      'project': ?project,
      'rolloutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AppHostingTrafficRolloutPolicy,
            Map<String, dynamic>
          >(rolloutPolicy, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            AppHostingTrafficTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backend: pulumi.decodeInput(map['backend'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rolloutPolicy: pulumi.decodeOptionalObjectInput(
        map['rolloutPolicy'],
        AppHostingTrafficRolloutPolicy.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        AppHostingTrafficTarget.fromMap,
      ),
    );
  }
}
