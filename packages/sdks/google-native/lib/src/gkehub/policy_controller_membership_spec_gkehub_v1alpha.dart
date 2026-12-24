// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_controller_hub_config_gkehub_v1alpha.dart';

/// **Policy Controller**: Configuration for a single cluster. Intended to parallel the PolicyController CR.
class const PolicyControllerMembershipSpecGkehubV1alpha({
  /// Policy Controller configuration for the cluster.
  final pulumi.Input<PolicyControllerHubConfigGkehubV1alpha?>?
  policyControllerHubConfig,

  /// Version of Policy Controller installed.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyControllerHubConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyControllerHubConfigGkehubV1alpha,
            Map<String, dynamic>
          >(policyControllerHubConfig, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyControllerHubConfig: pulumi.decodeOptionalObjectInput(
        map['policyControllerHubConfig'],
        PolicyControllerHubConfigGkehubV1alpha.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
