// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_kind_expression.dart';
import 'google_privacy_dlp_v2_partition_id.dart';

/// Options defining a data set within Google Cloud Datastore.
class const GooglePrivacyDlpV2DatastoreOptions({
  /// The kind to process.
  final pulumi.Input<GooglePrivacyDlpV2KindExpression?>? kind,

  /// A partition ID identifies a grouping of entities. The grouping is always by project and namespace, however the namespace ID may be empty.
  final pulumi.Input<GooglePrivacyDlpV2PartitionId?>? partitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2KindExpression,
            Map<String, dynamic>
          >(kind, (value) => value.toMap()),
      'partitionId':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2PartitionId,
            Map<String, dynamic>
          >(partitionId, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalObjectInput(
        map['kind'],
        GooglePrivacyDlpV2KindExpression.fromMap,
      ),
      partitionId: pulumi.decodeOptionalObjectInput(
        map['partitionId'],
        GooglePrivacyDlpV2PartitionId.fromMap,
      ),
    );
  }
}
