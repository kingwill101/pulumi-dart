// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_healthcare_source_response.dart';

/// AnnotationSource holds the source information of the annotation.
class const AnnotationSourceResponse({
  /// Cloud Healthcare API resource.
  required final pulumi.Input<CloudHealthcareSourceResponse>
  cloudHealthcareSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudHealthcareSource':
          pulumi.Input.mapInputValue<
            CloudHealthcareSourceResponse,
            Map<String, dynamic>
          >(cloudHealthcareSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudHealthcareSource: pulumi.decodeObjectInput(
        map['cloudHealthcareSource'],
        CloudHealthcareSourceResponse.fromMap,
      ),
    );
  }
}
