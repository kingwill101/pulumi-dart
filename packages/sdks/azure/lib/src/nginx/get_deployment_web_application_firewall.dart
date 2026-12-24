// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_deployment_web_application_firewall_status.dart';

class const GetDeploymentWebApplicationFirewall({
  /// Whether WAF is enabled/disabled for this NGINX Deployment.
  required final pulumi.Input<bool> activationStateEnabled,

  /// A `status` block as defined below.
  required final pulumi.Input<List<GetDeploymentWebApplicationFirewallStatus>>
  statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationStateEnabled': activationStateEnabled,
      'statuses':
          pulumi.Input.mapInputValue<
            List<GetDeploymentWebApplicationFirewallStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  GetDeploymentWebApplicationFirewallStatus,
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
      statuses: pulumi.decodeInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentWebApplicationFirewallStatus.fromMap,
        ),
      ),
    );
  }
}
