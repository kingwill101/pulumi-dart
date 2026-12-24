// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_api_keys_response.dart';

/// Result data returned by listEndpointKeys.
class const ListEndpointKeysResult({
  /// Dictionary of Keys for the endpoint.
  final AccountApiKeysResponse? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keys': ?keys?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keys: pulumi.decodeNullableObject(
        map['keys'],
        AccountApiKeysResponse.fromMap,
      ),
    );
  }
}
