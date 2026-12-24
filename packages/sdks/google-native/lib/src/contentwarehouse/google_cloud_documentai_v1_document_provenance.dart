// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_provenance_parent.dart';
import 'google_cloud_documentai_v1_document_provenance_type.dart';

/// Structure to identify provenance relationships between annotations in different revisions.
class const GoogleCloudDocumentaiV1DocumentProvenance({
  /// The Id of this operation. Needs to be unique within the scope of the revision.
  final pulumi.Input<int?>? id,

  /// References to the original elements that are replaced.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentProvenanceParent>?>?
  parents,

  /// The index of the revision that produced this element.
  final pulumi.Input<int?>? revision,

  /// The type of provenance operation.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenanceType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'parents':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentProvenanceParent>,
            List<Map<String, dynamic>>
          >(
            parents,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentProvenanceParent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'revision': ?revision,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentProvenanceType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      parents: pulumi.decodeOptionalInput(
        map['parents'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentProvenanceParent.fromMap,
        ),
      ),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GoogleCloudDocumentaiV1DocumentProvenanceType.fromValue,
      ),
    );
  }
}
