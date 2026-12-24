// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_dlp_dataset_zero_trust_dlp_dataset_args_doc}
/// The set of arguments for ZeroTrustDlpDataset.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_dataset_zero_trust_dlp_dataset_args_doc}
class const ZeroTrustDlpDatasetArgs({
  required final pulumi.Input<String> accountId,

  /// Only applies to custom word lists.
  /// Determines if the words should be matched in a case-sensitive manner
  /// Cannot be set to false if `secret` is true or undefined
  final pulumi.Input<bool?>? caseSensitive,
  final pulumi.Input<String?>? datasetId,

  /// The description of the dataset.
  final pulumi.Input<String?>? description,

  /// Dataset encoding version
  final pulumi.Input<int?>? encodingVersion,
  required final pulumi.Input<String> name,

  /// Generate a secret dataset.
  ///
  /// If true, the response will include a secret to use with the EDM encoder.
  /// If false, the response has no secret and the dataset is uploaded in plaintext.
  final pulumi.Input<bool?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'caseSensitive': ?caseSensitive,
      'datasetId': ?datasetId,
      'description': ?description,
      'encodingVersion': ?encodingVersion,
      'name': name,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      datasetId: pulumi.decodeOptionalInput(
        map['datasetId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encodingVersion: pulumi.decodeOptionalInput(
        map['encodingVersion'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeBool),
    );
  }
}
