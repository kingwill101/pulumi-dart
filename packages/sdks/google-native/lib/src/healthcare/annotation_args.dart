// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'annotation_source.dart';
import 'image_annotation.dart';
import 'resource_annotation.dart';
import 'sensitive_text_annotation.dart';

/// {@template pulumi_healthcare_v1beta1_annotation_args_doc}
/// The set of arguments for Annotation.
/// {@endtemplate}
/// {@macro pulumi_healthcare_v1beta1_annotation_args_doc}
class const AnnotationArgs({
  /// Details of the source.
  final pulumi.Input<AnnotationSource?>? annotationSource,
  required final pulumi.Input<String> annotationStoreId,

  /// Additional information for this annotation record, such as annotator and verifier information or study campaign.
  final pulumi.Input<Map<String, String>?>? customData,
  required final pulumi.Input<String> datasetId,

  /// Annotations for images. For example, bounding polygons.
  final pulumi.Input<ImageAnnotation?>? imageAnnotation,
  final pulumi.Input<String?>? location,

  /// Resource name of the Annotation, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/annotationStores/{annotation_store_id}/annotations/{annotation_id}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Annotations for resource. For example, classification tags.
  final pulumi.Input<ResourceAnnotation?>? resourceAnnotation,

  /// Annotations for sensitive texts. For example, a range that describes the location of sensitive text.
  final pulumi.Input<SensitiveTextAnnotation?>? textAnnotation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationSource':
          ?pulumi.Input.mapOptionalInputValue<
            AnnotationSource,
            Map<String, dynamic>
          >(annotationSource, (value) => value.toMap()),
      'annotationStoreId': annotationStoreId,
      'customData': ?customData,
      'datasetId': datasetId,
      'imageAnnotation':
          ?pulumi.Input.mapOptionalInputValue<
            ImageAnnotation,
            Map<String, dynamic>
          >(imageAnnotation, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'resourceAnnotation':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceAnnotation,
            Map<String, dynamic>
          >(resourceAnnotation, (value) => value.toMap()),
      'textAnnotation':
          ?pulumi.Input.mapOptionalInputValue<
            SensitiveTextAnnotation,
            Map<String, dynamic>
          >(textAnnotation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationSource: pulumi.decodeOptionalObjectInput(
        map['annotationSource'],
        AnnotationSource.fromMap,
      ),
      annotationStoreId: pulumi.decodeInput(
        map['annotationStoreId'],
        pulumi.decodeString,
      ),
      customData: pulumi.decodeOptionalInput(
        map['customData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      imageAnnotation: pulumi.decodeOptionalObjectInput(
        map['imageAnnotation'],
        ImageAnnotation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceAnnotation: pulumi.decodeOptionalObjectInput(
        map['resourceAnnotation'],
        ResourceAnnotation.fromMap,
      ),
      textAnnotation: pulumi.decodeOptionalObjectInput(
        map['textAnnotation'],
        SensitiveTextAnnotation.fromMap,
      ),
    );
  }
}
