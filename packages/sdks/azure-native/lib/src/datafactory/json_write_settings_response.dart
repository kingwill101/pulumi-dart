// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Json write settings.
class const JsonWriteSettingsResponse({
  /// File pattern of JSON. This setting controls the way a collection of JSON objects will be treated. The default value is 'setOfObjects'. It is case-sensitive.
  final pulumi.Input<dynamic>? filePattern,

  /// The write setting type.
  /// Expected value is 'JsonWriteSettings'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filePattern': ?filePattern, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePattern: pulumi.decodeOptionalInput(
        map['filePattern'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
