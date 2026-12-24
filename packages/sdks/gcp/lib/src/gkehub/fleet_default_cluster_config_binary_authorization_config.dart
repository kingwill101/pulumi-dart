// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_default_cluster_config_binary_authorization_config_policy_binding.dart';

class const FleetDefaultClusterConfigBinaryAuthorizationConfig({
  /// Mode of operation for binauthz policy evaluation.
  /// Possible values are: `DISABLED`, `POLICY_BINDINGS`.
  final pulumi.Input<String?>? evaluationMode,

  /// Binauthz policies that apply to this cluster.
  /// Structure is documented below.
  final pulumi.Input<
    List<FleetDefaultClusterConfigBinaryAuthorizationConfigPolicyBinding>?
  >?
  policyBindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationMode': ?evaluationMode,
      'policyBindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FleetDefaultClusterConfigBinaryAuthorizationConfigPolicyBinding
            >,
            List<Map<String, dynamic>>
          >(
            policyBindings,
            (value) =>
                pulumi.Input.encodeList<
                  FleetDefaultClusterConfigBinaryAuthorizationConfigPolicyBinding,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationMode: pulumi.decodeOptionalInput(
        map['evaluationMode'],
        pulumi.decodeString,
      ),
      policyBindings: pulumi.decodeOptionalInput(
        map['policyBindings'],
        (value) => pulumi.decodeObjectList(
          value,
          FleetDefaultClusterConfigBinaryAuthorizationConfigPolicyBinding
              .fromMap,
        ),
      ),
    );
  }
}
