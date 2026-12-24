// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_aiintegration_status_response_properties_response.dart';

/// Result data returned by getOpenAIStatus.
class const GetOpenAIStatusResult({
  /// Status of the OpenAI Integration
  final OpenAIIntegrationStatusResponsePropertiesResponse? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'properties': ?properties?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeNullableObject(
        map['properties'],
        OpenAIIntegrationStatusResponsePropertiesResponse.fromMap,
      ),
    );
  }
}
