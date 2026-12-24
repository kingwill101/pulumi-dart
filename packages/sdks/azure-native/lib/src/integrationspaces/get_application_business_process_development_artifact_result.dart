// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_process_development_artifact_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getApplicationBusinessProcessDevelopmentArtifact.
class const GetApplicationBusinessProcessDevelopmentArtifactResult({
  /// The name of the business process development artifact.
  final String? name,

  /// The properties of the business process development artifact.
  final BusinessProcessDevelopmentArtifactPropertiesResponse? properties,

  /// The system data of the business process development artifact.
  final SystemDataResponse? systemData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties': ?properties?.toMap(),
      'systemData': ?systemData?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        BusinessProcessDevelopmentArtifactPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
    );
  }
}
