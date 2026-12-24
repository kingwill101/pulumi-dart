// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_signed_identifier_response.dart';

/// Result data returned by getTable.
class const GetTableResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// List of stored access policies specified on the table.
  final List<TableSignedIdentifierResponse>? signedIdentifiers,

  /// Table name under the specified account
  final String? tableName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'signedIdentifiers': ?switch (signedIdentifiers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TableSignedIdentifierResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tableName': ?tableName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      signedIdentifiers: pulumi.decodeOptional(
        map['signedIdentifiers'],
        (value) => pulumi.decodeObjectList(
          value,
          TableSignedIdentifierResponse.fromMap,
        ),
      ),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
