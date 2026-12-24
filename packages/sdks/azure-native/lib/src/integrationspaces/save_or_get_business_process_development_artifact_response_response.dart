// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_process_development_artifact_properties_response.dart';
import 'system_data_response.dart';

/// The business process development artifact save or get response.
class const SaveOrGetBusinessProcessDevelopmentArtifactResponseResponse({
  /// The name of the business process development artifact.
  required final pulumi.Input<String> name,

  /// The properties of the business process development artifact.
  final pulumi.Input<BusinessProcessDevelopmentArtifactPropertiesResponse?>?
  properties,

  /// The system data of the business process development artifact.
  required final pulumi.Input<SystemDataResponse> systemData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            BusinessProcessDevelopmentArtifactPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        BusinessProcessDevelopmentArtifactPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
    );
  }
}
