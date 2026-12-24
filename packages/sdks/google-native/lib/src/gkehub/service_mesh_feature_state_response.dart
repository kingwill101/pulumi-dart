// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_mesh_analysis_message_response.dart';

/// **Service Mesh**: State for the whole Hub, as analyzed by the Service Mesh Hub Controller.
class const ServiceMeshFeatureStateResponse({
  /// Results of running Service Mesh analyzers.
  required final pulumi.Input<List<ServiceMeshAnalysisMessageResponse>>
  analysisMessages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisMessages':
          pulumi.Input.mapInputValue<
            List<ServiceMeshAnalysisMessageResponse>,
            List<Map<String, dynamic>>
          >(
            analysisMessages,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceMeshAnalysisMessageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisMessages: pulumi.decodeInput(
        map['analysisMessages'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceMeshAnalysisMessageResponse.fromMap,
        ),
      ),
    );
  }
}
