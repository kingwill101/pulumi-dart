// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dlp_dataset_get_zero_trust_dlp_dataset_args_doc}
/// Arguments for getZeroTrustDlpDataset.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dlp_dataset_get_zero_trust_dlp_dataset_args_doc}
class const GetZeroTrustDlpDatasetArgs({
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> datasetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'datasetId': datasetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
    );
  }
}
