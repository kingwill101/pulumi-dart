// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceConfigurationResourceConfigurationDefinitionIpResource({
  /// IP Address of the Resource for this configuration.
  required final pulumi.Input<String> ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ipAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
    );
  }
}
