// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'console_properties_response.dart';

/// Result data returned by getConsoleWithLocation.
class const GetConsoleWithLocationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Cloud shell console properties.
  final ConsolePropertiesResponse? properties,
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
        ConsolePropertiesResponse.fromMap,
      ),
    );
  }
}
