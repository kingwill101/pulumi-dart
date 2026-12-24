// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_profile_response.dart';
import 'apiserver_access_profile_response.dart';

/// The FleetHubProfile configures the fleet hub.
class const FleetHubProfileResponse({
  /// The agent profile for the Fleet hub.
  final pulumi.Input<AgentProfileResponse?>? agentProfile,

  /// The access profile for the Fleet hub API server.
  final pulumi.Input<APIServerAccessProfileResponse?>? apiServerAccessProfile,

  /// DNS prefix used to create the FQDN for the Fleet hub.
  final pulumi.Input<String?>? dnsPrefix,

  /// The FQDN of the Fleet hub.
  required final pulumi.Input<String> fqdn,

  /// The Kubernetes version of the Fleet hub.
  required final pulumi.Input<String> kubernetesVersion,

  /// The Azure Portal FQDN of the Fleet hub.
  required final pulumi.Input<String> portalFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AgentProfileResponse,
            Map<String, dynamic>
          >(agentProfile, (value) => value.toMap()),
      'apiServerAccessProfile':
          ?pulumi.Input.mapOptionalInputValue<
            APIServerAccessProfileResponse,
            Map<String, dynamic>
          >(apiServerAccessProfile, (value) => value.toMap()),
      'dnsPrefix': ?dnsPrefix,
      'fqdn': fqdn,
      'kubernetesVersion': kubernetesVersion,
      'portalFqdn': portalFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentProfile: pulumi.decodeOptionalObjectInput(
        map['agentProfile'],
        AgentProfileResponse.fromMap,
      ),
      apiServerAccessProfile: pulumi.decodeOptionalObjectInput(
        map['apiServerAccessProfile'],
        APIServerAccessProfileResponse.fromMap,
      ),
      dnsPrefix: pulumi.decodeOptionalInput(
        map['dnsPrefix'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      kubernetesVersion: pulumi.decodeInput(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      portalFqdn: pulumi.decodeInput(map['portalFqdn'], pulumi.decodeString),
    );
  }
}
