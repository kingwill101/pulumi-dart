// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a single IP configuration properties.
class const VirtualApplianceIPConfigurationPropertiesResponse({
  /// Whether or not this is primary IP configuration of the NIC.
  final pulumi.Input<bool?>? primary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'primary': ?primary};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
    );
  }
}
