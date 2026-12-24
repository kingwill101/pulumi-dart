// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_controller_hub_config_response_gkehub_v1beta.dart';

/// **Policy Controller**: Configuration for a single cluster. Intended to parallel the PolicyController CR.
class const PolicyControllerMembershipSpecResponseGkehubV1beta({
  /// Policy Controller configuration for the cluster.
  required final pulumi.Input<PolicyControllerHubConfigResponseGkehubV1beta>
  policyControllerHubConfig,

  /// Version of Policy Controller installed.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyControllerHubConfig':
          pulumi.Input.mapInputValue<
            PolicyControllerHubConfigResponseGkehubV1beta,
            Map<String, dynamic>
          >(policyControllerHubConfig, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyControllerHubConfig: pulumi.decodeObjectInput(
        map['policyControllerHubConfig'],
        PolicyControllerHubConfigResponseGkehubV1beta.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
