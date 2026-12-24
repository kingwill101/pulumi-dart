// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServerDnsAlias.
class const GetServerDnsAliasResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The fully qualified DNS record for alias
  final String? azureDnsRecord,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureDnsRecord': ?azureDnsRecord,
      'id': ?id,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureDnsRecord: pulumi.decodeOptional(
        map['azureDnsRecord'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
