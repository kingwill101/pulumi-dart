// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkersScriptSubdomain.
class const GetWorkersScriptSubdomainResult({
  /// Identifier.
  final String? accountId,

  /// Whether the Worker is available on the workers.dev subdomain.
  final bool? enabled,

  /// Whether the Worker's Preview URLs are available on the workers.dev subdomain.
  final bool? previewsEnabled,

  /// Name of the script.
  final String? scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'enabled': ?enabled,
      'previewsEnabled': ?previewsEnabled,
      'scriptName': ?scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      previewsEnabled: pulumi.decodeOptional(
        map['previewsEnabled'],
        pulumi.decodeBool,
      ),
      scriptName: pulumi.decodeOptional(map['scriptName'], pulumi.decodeString),
    );
  }
}
