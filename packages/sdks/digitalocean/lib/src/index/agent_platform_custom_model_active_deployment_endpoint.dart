// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentPlatformCustomModelActiveDeploymentEndpoint({
  /// Private endpoint FQDN.
  final pulumi.Input<String?>? privateEndpointFqdn,

  /// Public endpoint FQDN, if enabled.
  final pulumi.Input<String?>? publicEndpointFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointFqdn': ?privateEndpointFqdn,
      'publicEndpointFqdn': ?publicEndpointFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpointFqdn: pulumi.decodeOptionalInput(
        map['privateEndpointFqdn'],
        pulumi.decodeString,
      ),
      publicEndpointFqdn: pulumi.decodeOptionalInput(
        map['publicEndpointFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
