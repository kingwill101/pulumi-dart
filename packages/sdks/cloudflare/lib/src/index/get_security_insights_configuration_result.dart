// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSecurityInsightsConfiguration.
class const GetSecurityInsightsConfigurationResult({
  /// Identifier.
  final String? accountId,

  /// Identifier.
  final String? id,

  /// Whether on-demand and scheduled scans are enabled for the account.
  final bool? scansEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'scansEnabled': ?scansEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      scansEnabled: pulumi.decodeOptional(
        map['scansEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
