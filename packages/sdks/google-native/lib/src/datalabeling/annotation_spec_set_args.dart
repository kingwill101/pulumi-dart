// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datalabeling_v1beta1_annotation_spec.dart';

/// {@template pulumi_datalabeling_v1beta1_annotation_spec_set_args_doc}
/// The set of arguments for AnnotationSpecSet.
/// {@endtemplate}
/// {@macro pulumi_datalabeling_v1beta1_annotation_spec_set_args_doc}
class const AnnotationSpecSetArgs({
  /// The array of AnnotationSpecs that you define when you create the AnnotationSpecSet. These are the possible labels for the labeling task.
  required final pulumi.Input<
    List<GoogleCloudDatalabelingV1beta1AnnotationSpec>
  >
  annotationSpecs,

  /// Optional. User-provided description of the annotation specification set. The description can be up to 10,000 characters long.
  final pulumi.Input<String?>? description,

  /// The display name for AnnotationSpecSet that you define when you create it. Maximum of 64 characters.
  required final pulumi.Input<String> displayName,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationSpecs':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDatalabelingV1beta1AnnotationSpec>,
            List<Map<String, dynamic>>
          >(
            annotationSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatalabelingV1beta1AnnotationSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'displayName': displayName,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationSpecs: pulumi.decodeInput(
        map['annotationSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatalabelingV1beta1AnnotationSpec.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
