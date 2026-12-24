// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_types.dart';

/// Metadata for a Link's property mapping.
class const TypePropertiesMapping({
  /// Link type.
  final pulumi.Input<LinkTypes?>? linkType,

  /// Property name on the source Entity Type.
  required final pulumi.Input<String> sourcePropertyName,

  /// Property name on the target Entity Type.
  required final pulumi.Input<String> targetPropertyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkType': ?pulumi.Input.mapOptionalInputValue<LinkTypes, String>(
        linkType,
        (value) => value.wireValue,
      ),
      'sourcePropertyName': sourcePropertyName,
      'targetPropertyName': targetPropertyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkType: pulumi.decodeEnumOptionalInput(
        map['linkType'],
        LinkTypes.fromValue,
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
