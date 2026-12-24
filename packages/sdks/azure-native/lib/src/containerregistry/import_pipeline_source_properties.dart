// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the import pipeline source.
class ImportPipelineSourceProperties {
  /// They key vault secret uri to obtain the source storage SAS token.
  final pulumi.Input<String> keyVaultUri;

  /// The type of source for the import pipeline.
  final pulumi.Input<dynamic>? type;

  /// The source uri of the import pipeline.
  /// When 'AzureStorageBlob': "https://accountName.blob.core.windows.net/containerName/blobName"
  /// When 'AzureStorageBlobContainer': "https://accountName.blob.core.windows.net/containerName"
  final pulumi.Input<String?>? uri;

  /// Creates a new [ImportPipelineSourceProperties].
  /// [keyVaultUri] They key vault secret uri to obtain the source storage SAS token.
  /// [type] The type of source for the import pipeline.
  /// [uri] The source uri of the import pipeline.
  new({required this.keyVaultUri, pulumi.Input<dynamic>? type, this.uri})
    : type = type ?? pulumi.Input.fromValue('AzureStorageBlobContainer');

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
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
