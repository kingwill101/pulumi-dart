// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_definition_eks_properties_pod_properties.dart';

class const JobDefinitionEksProperties({
  /// Properties for the Kubernetes pod resources of a job. See `podProperties` below.
  required final pulumi.Input<JobDefinitionEksPropertiesPodProperties>
  podProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podProperties':
          pulumi.Input.mapInputValue<
            JobDefinitionEksPropertiesPodProperties,
            Map<String, dynamic>
          >(podProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podProperties: pulumi.decodeObjectInput(
        map['podProperties'],
        JobDefinitionEksPropertiesPodProperties.fromMap,
      ),
    );
  }
}
