// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalabeling_v1beta1_get_annotation_spec_set_args_doc}
/// Arguments for getAnnotationSpecSet.
/// {@endtemplate}
/// {@macro pulumi_datalabeling_v1beta1_get_annotation_spec_set_args_doc}
class const GetAnnotationSpecSetArgs({
  required final pulumi.Input<String> annotationSpecSetId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationSpecSetId': annotationSpecSetId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationSpecSetId: pulumi.decodeInput(
        map['annotationSpecSetId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
