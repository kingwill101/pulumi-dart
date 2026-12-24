// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Visual icon definition of an entity
class const IconDefinitionResponse({
  /// Custom data. Base64-encoded SVG data. If set, this overrides the built-in icon.
  final pulumi.Input<String?>? customData,

  /// Name of the built-in icon, or 'Custom' to use customData
  required final pulumi.Input<String> iconName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customData': ?customData, 'iconName': iconName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customData: pulumi.decodeOptionalInput(
        map['customData'],
        pulumi.decodeString,
      ),
      iconName: pulumi.decodeInput(map['iconName'], pulumi.decodeString),
    );
  }
}
