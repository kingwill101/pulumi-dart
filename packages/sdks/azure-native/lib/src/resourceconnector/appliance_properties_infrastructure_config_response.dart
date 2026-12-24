// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains infrastructure information about the Appliance
class const AppliancePropertiesInfrastructureConfigResponse({
  /// Information about the connected appliance.
  final pulumi.Input<String?>? provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'provider': ?provider};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
    );
  }
}
