// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how to store annotations during de-identification operation.
class const AnnotationConfigResponse({
  /// The name of the annotation store, in the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/annotationStores/{annotation_store_id}`). * The destination annotation store must be in the same project as the source data. De-identifying data across multiple projects is not supported. * The destination annotation store must exist when using DeidentifyDicomStore or DeidentifyFhirStore. DeidentifyDataset automatically creates the destination annotation store.
  required final pulumi.Input<String> annotationStoreName,

  /// If set to true, the sensitive texts are included in SensitiveTextAnnotation of Annotation.
  required final pulumi.Input<bool> storeQuote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationStoreName': annotationStoreName,
      'storeQuote': storeQuote,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationStoreName: pulumi.decodeInput(
        map['annotationStoreName'],
        pulumi.decodeString,
      ),
      storeQuote: pulumi.decodeInput(map['storeQuote'], pulumi.decodeBool),
    );
  }
}
