// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_properties_response.dart';

/// Result data returned by getUserSettingsWithLocation.
class const GetUserSettingsWithLocationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The cloud shell user settings properties.
  final UserPropertiesResponse? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'properties': ?properties?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        UserPropertiesResponse.fromMap,
      ),
    );
  }
}
