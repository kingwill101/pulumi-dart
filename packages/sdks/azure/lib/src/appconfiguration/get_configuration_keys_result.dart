// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_configuration_keys_item.dart';

/// Result data returned by getConfigurationKeys.
class const GetConfigurationKeysResult({
  final String? configurationStoreId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of `items` blocks as defined below.
  final List<GetConfigurationKeysItem>? items,

  /// The name of the App Configuration Key.
  final String? key,

  /// The label of the App Configuration Key.
  final String? label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationStoreId': ?configurationStoreId,
      'id': ?id,
      'items': ?switch (items) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationKeysItem,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'key': ?key,
      'label': ?label,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationStoreId: pulumi.decodeOptional(
        map['configurationStoreId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      items: pulumi.decodeOptional(
        map['items'],
        (value) =>
            pulumi.decodeObjectList(value, GetConfigurationKeysItem.fromMap),
      ),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      label: pulumi.decodeOptional(map['label'], pulumi.decodeString),
    );
  }
}
