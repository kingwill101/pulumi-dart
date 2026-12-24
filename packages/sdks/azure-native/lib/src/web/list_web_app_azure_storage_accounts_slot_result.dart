// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_storage_info_value_response.dart';

/// Result data returned by listWebAppAzureStorageAccountsSlot.
class const ListWebAppAzureStorageAccountsSlotResult({
  /// Resource Id.
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// Resource Name.
  final String? name,

  /// Azure storage accounts.
  final Map<String, AzureStorageInfoValueResponse>? properties,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'properties': ?switch (properties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            AzureStorageInfoValueResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(
        map['properties'],
        (value) => pulumi.decodeObjectMap(
          value,
          AzureStorageInfoValueResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
