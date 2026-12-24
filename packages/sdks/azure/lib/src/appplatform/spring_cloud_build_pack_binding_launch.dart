// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudBuildPackBindingLaunch({
  /// Specifies a map of non-sensitive properties for launchProperties.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Specifies a map of sensitive properties for launchProperties.
  final pulumi.Input<Map<String, String>?>? secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'properties': ?properties, 'secrets': ?secrets};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
