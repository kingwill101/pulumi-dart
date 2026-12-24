// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Automanage configuration profile properties.
class const ConfigurationProfilePropertiesResponse({
  /// configuration dictionary of the configuration profile.
  final pulumi.Input<dynamic>? configuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configuration': ?configuration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalInput(
        map['configuration'],
        (value) => value,
      ),
    );
  }
}
