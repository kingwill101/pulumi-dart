// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_mesh_type_response.dart';

/// AnalysisMessageBase describes some common information that is needed for all messages.
class const ServiceMeshAnalysisMessageBaseResponse({
  /// A url pointing to the Service Mesh or Istio documentation for this specific error type.
  required final pulumi.Input<String> documentationUrl,

  /// Represents how severe a message is.
  required final pulumi.Input<String> level,

  /// Represents the specific type of a message.
  required final pulumi.Input<ServiceMeshTypeResponse> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documentationUrl': documentationUrl,
      'level': level,
      'type':
          pulumi.Input.mapInputValue<
            ServiceMeshTypeResponse,
            Map<String, dynamic>
          >(type, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentationUrl: pulumi.decodeInput(
        map['documentationUrl'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeInput(map['level'], pulumi.decodeString),
      type: pulumi.decodeObjectInput(
        map['type'],
        ServiceMeshTypeResponse.fromMap,
      ),
    );
  }
}
