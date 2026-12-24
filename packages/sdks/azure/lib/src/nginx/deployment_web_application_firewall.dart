// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_web_application_firewall_status.dart';

class const DeploymentWebApplicationFirewall({
  /// Whether WAF is enabled/disabled for this NGINX Deployment.
  required final pulumi.Input<bool> activationStateEnabled,

  /// A `status` block as defined below.
  final pulumi.Input<List<DeploymentWebApplicationFirewallStatus>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationStateEnabled': activationStateEnabled,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentWebApplicationFirewallStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentWebApplicationFirewallStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationStateEnabled: pulumi.decodeInput(
        map['activationStateEnabled'],
        pulumi.decodeBool,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentWebApplicationFirewallStatus.fromMap,
        ),
      ),
    );
  }
}
