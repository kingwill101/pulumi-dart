// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datalabeling_v1beta1_annotation_spec_response.dart';

/// Result data returned by getAnnotationSpecSet.
class const GetAnnotationSpecSetResult({
  /// The array of AnnotationSpecs that you define when you create the AnnotationSpecSet. These are the possible labels for the labeling task.
  final List<GoogleCloudDatalabelingV1beta1AnnotationSpecResponse>?
  annotationSpecs,

  /// The names of any related resources that are blocking changes to the annotation spec set.
  final List<String>? blockingResources,

  /// Optional. User-provided description of the annotation specification set. The description can be up to 10,000 characters long.
  final String? description,

  /// The display name for AnnotationSpecSet that you define when you create it. Maximum of 64 characters.
  final String? displayName,

  /// The AnnotationSpecSet resource name in the following format: "projects/{project_id}/annotationSpecSets/{annotation_spec_set_id}"
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationSpecs': ?switch (annotationSpecs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDatalabelingV1beta1AnnotationSpecResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'blockingResources': ?blockingResources,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationSpecs: pulumi.decodeOptional(
        map['annotationSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatalabelingV1beta1AnnotationSpecResponse.fromMap,
        ),
      ),
      blockingResources: pulumi.decodeOptional(
        map['blockingResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
