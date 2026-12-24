// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Agent identity configuration
class const AgentIdentityResponse({
  /// Client ID (GUID) for the agent identity
  required final pulumi.Input<String> clientId,

  /// Indicates whether the agent identity is enabled
  required final pulumi.Input<bool> enabled,

  /// Initial sponsor group ID (required for agent identity)
  required final pulumi.Input<String> initialSponsorGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'enabled': enabled,
      'initialSponsorGroupId': initialSponsorGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      initialSponsorGroupId: pulumi.decodeInput(
        map['initialSponsorGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
