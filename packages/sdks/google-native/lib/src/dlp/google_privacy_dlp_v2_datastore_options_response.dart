// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_kind_expression_response.dart';
import 'google_privacy_dlp_v2_partition_id_response.dart';

/// Options defining a data set within Google Cloud Datastore.
class const GooglePrivacyDlpV2DatastoreOptionsResponse({
  /// The kind to process.
  required final pulumi.Input<GooglePrivacyDlpV2KindExpressionResponse> kind,

  /// A partition ID identifies a grouping of entities. The grouping is always by project and namespace, however the namespace ID may be empty.
  required final pulumi.Input<GooglePrivacyDlpV2PartitionIdResponse>
  partitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2KindExpressionResponse,
            Map<String, dynamic>
          >(kind, (value) => value.toMap()),
      'partitionId':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2PartitionIdResponse,
            Map<String, dynamic>
          >(partitionId, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeObjectInput(
        map['kind'],
        GooglePrivacyDlpV2KindExpressionResponse.fromMap,
      ),
      partitionId: pulumi.decodeObjectInput(
        map['partitionId'],
        GooglePrivacyDlpV2PartitionIdResponse.fromMap,
      ),
    );
  }
}
