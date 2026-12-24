// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecDeploymentSpecPscInterfaceConfigDnsPeeringConfig({
  /// Required. The DNS name suffix of the zone being peered
  /// to, e.g., "my-internal-domain.corp.".
  /// Must end with a dot.
  required final pulumi.Input<String> domain,

  /// Required. The VPC network name in the targetProject
  /// where the DNS zone specified by 'domain' is visible.
  required final pulumi.Input<String> targetNetwork,

  /// Required. The project id hosting the Cloud DNS managed
  /// zone that contains the 'domain'.
  /// The Vertex AI service Agent requires the dns.peer role
  /// on this project.
  required final pulumi.Input<String> targetProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'targetNetwork': targetNetwork,
      'targetProject': targetProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      targetNetwork: pulumi.decodeInput(
        map['targetNetwork'],
        pulumi.decodeString,
      ),
      targetProject: pulumi.decodeInput(
        map['targetProject'],
        pulumi.decodeString,
      ),
    );
  }
}
