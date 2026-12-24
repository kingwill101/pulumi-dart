// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineJobMappingPipelineJobFhirStreamingSource({
  /// Describes the streaming FHIR data source.
  final pulumi.Input<String?>? description,

  /// The path to the FHIR store in the format projects/{projectId}/locations/{locationId}/datasets/{datasetId}/fhirStores/{fhirStoreId}.
  required final pulumi.Input<String> fhirStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'fhirStore': fhirStore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fhirStore: pulumi.decodeInput(map['fhirStore'], pulumi.decodeString),
    );
  }
}
