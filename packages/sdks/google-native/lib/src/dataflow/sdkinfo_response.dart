// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SDK Information.
class const SDKInfoResponse({
  /// The SDK Language.
  required final pulumi.Input<String> language,

  /// Optional. The SDK version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'language': language, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      language: pulumi.decodeInput(map['language'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
