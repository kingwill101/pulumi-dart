// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration properties for a .NET Component
class const DotNetComponentConfigurationPropertyResponse({
  /// The name of the property
  final pulumi.Input<String?>? propertyName,

  /// The value of the property
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'propertyName': ?propertyName, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propertyName: pulumi.decodeOptionalInput(
        map['propertyName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
