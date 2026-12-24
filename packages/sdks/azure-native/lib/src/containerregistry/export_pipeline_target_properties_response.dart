// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the export pipeline target.
class const ExportPipelineTargetPropertiesResponse({
  /// They key vault secret uri to obtain the target storage SAS token.
  required final pulumi.Input<String> keyVaultUri,

  /// The type of target for the export pipeline.
  final pulumi.Input<String?>? type,

  /// The target uri of the export pipeline.
  /// When 'AzureStorageBlob': "https://accountName.blob.core.windows.net/containerName/blobName"
  /// When 'AzureStorageBlobContainer':  "https://accountName.blob.core.windows.net/containerName"
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultUri': keyVaultUri,
      'type': ?type,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
