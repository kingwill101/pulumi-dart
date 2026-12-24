// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_api_key_response_properties_response.dart';

/// Result data returned by getOrganizationApiKey.
class const GetOrganizationApiKeyResult({
  final UserApiKeyResponsePropertiesResponse? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'properties': ?properties?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeNullableObject(
        map['properties'],
        UserApiKeyResponsePropertiesResponse.fromMap,
      ),
    );
  }
}
