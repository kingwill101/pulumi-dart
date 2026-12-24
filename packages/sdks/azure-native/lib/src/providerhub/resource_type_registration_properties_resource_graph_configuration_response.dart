// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource graph configuration.
class const ResourceTypeRegistrationPropertiesResourceGraphConfigurationResponse({
  /// The api version.
  final pulumi.Input<String?>? apiVersion,

  /// Whether it's enabled.
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiVersion': ?apiVersion, 'enabled': ?enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
