// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'annotation_source_response.dart';
import 'image_annotation_response.dart';
import 'resource_annotation_response.dart';
import 'sensitive_text_annotation_response.dart';

/// Result data returned by getAnnotation.
class const GetAnnotationResult({
  /// Details of the source.
  final AnnotationSourceResponse? annotationSource,

  /// Additional information for this annotation record, such as annotator and verifier information or study campaign.
  final Map<String, String>? customData,

  /// Annotations for images. For example, bounding polygons.
  final ImageAnnotationResponse? imageAnnotation,

  /// Resource name of the Annotation, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/annotationStores/{annotation_store_id}/annotations/{annotation_id}`.
  final String? name,

  /// Annotations for resource. For example, classification tags.
  final ResourceAnnotationResponse? resourceAnnotation,

  /// Annotations for sensitive texts. For example, a range that describes the location of sensitive text.
  final SensitiveTextAnnotationResponse? textAnnotation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationSource': ?annotationSource?.toMap(),
      'customData': ?customData,
      'imageAnnotation': ?imageAnnotation?.toMap(),
      'name': ?name,
      'resourceAnnotation': ?resourceAnnotation?.toMap(),
      'textAnnotation': ?textAnnotation?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationSource: pulumi.decodeNullableObject(
        map['annotationSource'],
        AnnotationSourceResponse.fromMap,
      ),
      customData: pulumi.decodeOptional(
        map['customData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      imageAnnotation: pulumi.decodeNullableObject(
        map['imageAnnotation'],
        ImageAnnotationResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceAnnotation: pulumi.decodeNullableObject(
        map['resourceAnnotation'],
        ResourceAnnotationResponse.fromMap,
      ),
      textAnnotation: pulumi.decodeNullableObject(
        map['textAnnotation'],
        SensitiveTextAnnotationResponse.fromMap,
      ),
    );
  }
}
