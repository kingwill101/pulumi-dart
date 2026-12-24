// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RegistryEndpointTrustedSettings properties
class const RegistryEndpointTrustedSettingsResponse({
  /// The trust properties for the registry endpoint.
  required final pulumi.Input<dynamic> trustedSigningKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'trustedSigningKeys': trustedSigningKeys};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trustedSigningKeys: pulumi.decodeInput(
        map['trustedSigningKeys'],
        (value) => value,
      ),
    );
  }
}
