// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_eks_property_pod_property.dart';

class const GetJobDefinitionEksProperty({
  /// Properties for the Kubernetes pod resources of a job. See `podProperties` below.
  required final pulumi.Input<List<GetJobDefinitionEksPropertyPodProperty>>
  podProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podProperties':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionEksPropertyPodProperty>,
            List<Map<String, dynamic>>
          >(
            podProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podProperties: pulumi.decodeInput(
        map['podProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodProperty.fromMap,
        ),
      ),
    );
  }
}
