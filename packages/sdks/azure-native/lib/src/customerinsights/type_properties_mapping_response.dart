// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a Link's property mapping.
class const TypePropertiesMappingResponse({
  /// Link type.
  final pulumi.Input<String?>? linkType,

  /// Property name on the source Entity Type.
  required final pulumi.Input<String> sourcePropertyName,

  /// Property name on the target Entity Type.
  required final pulumi.Input<String> targetPropertyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkType': ?linkType,
      'sourcePropertyName': sourcePropertyName,
      'targetPropertyName': targetPropertyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkType: pulumi.decodeOptionalInput(
        map['linkType'],
        pulumi.decodeString,
      ),
      sourcePropertyName: pulumi.decodeInput(
        map['sourcePropertyName'],
        pulumi.decodeString,
      ),
      targetPropertyName: pulumi.decodeInput(
        map['targetPropertyName'],
        pulumi.decodeString,
      ),
    );
  }
}
