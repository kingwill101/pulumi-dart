// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_lineage_v1_entity_reference_response.dart';

/// A lineage between source and target entities.
class const GoogleCloudDatacatalogLineageV1EventLinkResponse({
  /// Reference to the source entity
  required final pulumi.Input<
    GoogleCloudDatacatalogLineageV1EntityReferenceResponse
  >
  source,

  /// Reference to the target entity
  required final pulumi.Input<
    GoogleCloudDatacatalogLineageV1EntityReferenceResponse
  >
  target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'source':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogLineageV1EntityReferenceResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogLineageV1EntityReferenceResponse,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeObjectInput(
        map['source'],
        GoogleCloudDatacatalogLineageV1EntityReferenceResponse.fromMap,
      ),
      target: pulumi.decodeObjectInput(
        map['target'],
        GoogleCloudDatacatalogLineageV1EntityReferenceResponse.fromMap,
      ),
    );
  }
}
