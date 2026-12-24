// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_profile.dart';
import 'apiserver_access_profile.dart';

/// The FleetHubProfile configures the fleet hub.
class const FleetHubProfile({
  /// The agent profile for the Fleet hub.
  final pulumi.Input<AgentProfile?>? agentProfile,

  /// The access profile for the Fleet hub API server.
  final pulumi.Input<APIServerAccessProfile?>? apiServerAccessProfile,

  /// DNS prefix used to create the FQDN for the Fleet hub.
  final pulumi.Input<String?>? dnsPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AgentProfile,
            Map<String, dynamic>
          >(agentProfile, (value) => value.toMap()),
      'apiServerAccessProfile':
          ?pulumi.Input.mapOptionalInputValue<
            APIServerAccessProfile,
            Map<String, dynamic>
          >(apiServerAccessProfile, (value) => value.toMap()),
      'dnsPrefix': ?dnsPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentProfile: pulumi.decodeOptionalObjectInput(
        map['agentProfile'],
        AgentProfile.fromMap,
      ),
      apiServerAccessProfile: pulumi.decodeOptionalObjectInput(
        map['apiServerAccessProfile'],
        APIServerAccessProfile.fromMap,
      ),
      dnsPrefix: pulumi.decodeOptionalInput(
        map['dnsPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
