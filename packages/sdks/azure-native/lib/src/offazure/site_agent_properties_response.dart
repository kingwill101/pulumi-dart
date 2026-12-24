// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class for site agent properties.
class const SiteAgentPropertiesResponse({
  /// Gets the ID of the agent.
  required final pulumi.Input<String> id,

  /// Gets or sets the key vault ARM Id.
  final pulumi.Input<String?>? keyVaultId,

  /// Gets or sets the key vault URI.
  final pulumi.Input<String?>? keyVaultUri,

  /// Gets the last heartbeat time of the agent in UTC.
  required final pulumi.Input<String> lastHeartBeatUtc,

  /// Gets the version of the agent.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'keyVaultId': ?keyVaultId,
      'keyVaultUri': ?keyVaultUri,
      'lastHeartBeatUtc': lastHeartBeatUtc,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      lastHeartBeatUtc: pulumi.decodeInput(
        map['lastHeartBeatUtc'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
