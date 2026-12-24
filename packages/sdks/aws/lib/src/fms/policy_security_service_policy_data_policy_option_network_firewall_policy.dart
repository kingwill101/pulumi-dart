// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicySecurityServicePolicyDataPolicyOptionNetworkFirewallPolicy({
  /// Deployment model for the firewall policy. To use a distributed model, remove the `policyOption` section. Valid values are `CENTRALIZED` and `DISTRIBUTED`.
  final pulumi.Input<String?>? firewallDeploymentModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallDeploymentModel': ?firewallDeploymentModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallDeploymentModel: pulumi.decodeOptionalInput(
        map['firewallDeploymentModel'],
        pulumi.decodeString,
      ),
    );
  }
}
