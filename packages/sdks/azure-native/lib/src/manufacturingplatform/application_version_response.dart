// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about application versions
class const ApplicationVersionResponse({
  /// Is Deprecated
  required final pulumi.Input<bool> isDeprecated,

  /// Is Latest
  required final pulumi.Input<bool> isLatest,

  /// Is Preview
  required final pulumi.Input<bool> isPreview,

  /// Application Version
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDeprecated': isDeprecated,
      'isLatest': isLatest,
      'isPreview': isPreview,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDeprecated: pulumi.decodeInput(map['isDeprecated'], pulumi.decodeBool),
      isLatest: pulumi.decodeInput(map['isLatest'], pulumi.decodeBool),
      isPreview: pulumi.decodeInput(map['isPreview'], pulumi.decodeBool),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
