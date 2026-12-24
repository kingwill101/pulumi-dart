// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedServerDnsAlias.
class const GetManagedServerDnsAliasResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The fully qualified DNS record for managed server alias
  final String? azureDnsRecord,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// The fully qualified public DNS record for managed server alias
  final String? publicAzureDnsRecord,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureDnsRecord': ?azureDnsRecord,
      'id': ?id,
      'name': ?name,
      'publicAzureDnsRecord': ?publicAzureDnsRecord,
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
      publicAzureDnsRecord: pulumi.decodeOptional(
        map['publicAzureDnsRecord'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
