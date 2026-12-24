// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_keys_item.dart';

/// Result data returned by getApiKeys.
class const GetApiKeysResult({
  /// Amazon Web Services Marketplace customer identifier, when integrating with the Amazon Web Services SaaS Marketplace.
  final String? customerId,

  /// ID of the API Key.
  final String? id,
  final bool? includeValues,

  /// List of objects containing API Key information. See below.
  final List<GetApiKeysItem>? items,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerId': ?customerId,
      'id': ?id,
      'includeValues': ?includeValues,
      'items': ?switch (items) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetApiKeysItem, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerId: pulumi.decodeOptional(map['customerId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeValues: pulumi.decodeOptional(
        map['includeValues'],
        pulumi.decodeBool,
      ),
      items: pulumi.decodeOptional(
        map['items'],
        (value) => pulumi.decodeObjectList(value, GetApiKeysItem.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
