// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// settings for compression.
class const CompressionSettingsResponse({
  /// List of content types on which compression applies. The value should be a valid MIME type.
  final pulumi.Input<List<String>?>? contentTypesToCompress,

  /// Indicates whether content compression is enabled on AzureFrontDoor. Default value is false. If compression is enabled, content will be served as compressed if user requests for a compressed version. Content won't be compressed on AzureFrontDoor when requested content is smaller than 1 byte or larger than 1 MB.
  final pulumi.Input<bool?>? isCompressionEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentTypesToCompress': ?contentTypesToCompress,
      'isCompressionEnabled': ?isCompressionEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentTypesToCompress: pulumi.decodeOptionalInput(
        map['contentTypesToCompress'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isCompressionEnabled: pulumi.decodeOptionalInput(
        map['isCompressionEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
