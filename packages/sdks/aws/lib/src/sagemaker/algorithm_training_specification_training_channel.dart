// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmTrainingSpecificationTrainingChannel({
  /// Description of the channel.
  final pulumi.Input<String?>? description,

  /// Whether the channel is required.
  final pulumi.Input<bool?>? isRequired,

  /// Channel name.
  required final pulumi.Input<String> name,

  /// Supported compression types. Allowed values are: `None` and `Gzip`.
  final pulumi.Input<List<String>?>? supportedCompressionTypes,

  /// Supported input content types.
  required final pulumi.Input<List<String>> supportedContentTypes,

  /// Supported training input modes.
  required final pulumi.Input<List<String>> supportedInputModes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'isRequired': ?isRequired,
      'name': name,
      'supportedCompressionTypes': ?supportedCompressionTypes,
      'supportedContentTypes': supportedContentTypes,
      'supportedInputModes': supportedInputModes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isRequired: pulumi.decodeOptionalInput(
        map['isRequired'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      supportedCompressionTypes: pulumi.decodeOptionalInput(
        map['supportedCompressionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedContentTypes: pulumi.decodeInput(
        map['supportedContentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedInputModes: pulumi.decodeInput(
        map['supportedInputModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
