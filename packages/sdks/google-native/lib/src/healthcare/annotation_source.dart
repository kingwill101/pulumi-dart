// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_healthcare_source.dart';

/// AnnotationSource holds the source information of the annotation.
class const AnnotationSource({
  /// Cloud Healthcare API resource.
  final pulumi.Input<CloudHealthcareSource?>? cloudHealthcareSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudHealthcareSource':
          ?pulumi.Input.mapOptionalInputValue<
            CloudHealthcareSource,
            Map<String, dynamic>
          >(cloudHealthcareSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudHealthcareSource: pulumi.decodeOptionalObjectInput(
        map['cloudHealthcareSource'],
        CloudHealthcareSource.fromMap,
      ),
    );
  }
}
