// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_provenance_parent_response.dart';

/// Structure to identify provenance relationships between annotations in different revisions.
class const GoogleCloudDocumentaiV1DocumentProvenanceResponse({
  /// References to the original elements that are replaced.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentProvenanceParentResponse>
  >
  parents,

  /// The index of the revision that produced this element.
  required final pulumi.Input<int> revision,

  /// The type of provenance operation.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parents':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentProvenanceParentResponse>,
            List<Map<String, dynamic>>
          >(
            parents,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentProvenanceParentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'revision': revision,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parents: pulumi.decodeInput(
        map['parents'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentProvenanceParentResponse.fromMap,
        ),
      ),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
