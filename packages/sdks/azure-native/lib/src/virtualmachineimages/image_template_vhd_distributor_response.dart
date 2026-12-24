// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Distribute via VHD in a storage account.
class const ImageTemplateVhdDistributorResponse({
  /// Tags that will be applied to the artifact once it has been created/updated by the distributor.
  final pulumi.Input<Map<String, String>?>? artifactTags,

  /// The name to be used for the associated RunOutput.
  required final pulumi.Input<String> runOutputName,

  /// Type of distribution.
  /// Expected value is 'VHD'.
  required final pulumi.Input<String> type,

  /// Optional Azure Storage URI for the distributed VHD blob. Omit to use the default (empty string) in which case VHD would be published to the storage account in the staging resource group.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactTags': ?artifactTags,
      'runOutputName': runOutputName,
      'type': type,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactTags: pulumi.decodeOptionalInput(
        map['artifactTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      runOutputName: pulumi.decodeInput(
        map['runOutputName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
