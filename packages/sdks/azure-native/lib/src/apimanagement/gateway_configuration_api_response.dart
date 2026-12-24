// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information regarding the Configuration API of the API Management gateway. This is only applicable for API gateway with Standard SKU.
class const GatewayConfigurationApiResponse({
  /// Hostname to which the agent connects to propagate configuration to the cloud.
  required final pulumi.Input<String> hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostname': hostname};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
    );
  }
}
