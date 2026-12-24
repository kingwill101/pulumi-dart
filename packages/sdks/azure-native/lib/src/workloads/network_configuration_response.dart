// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the network configuration type for SAP system infrastructure that is being deployed
class NetworkConfigurationResponse {
  /// Specifies whether a secondary IP address should be added to the network interface on all VMs of the SAP system being deployed
  final pulumi.Input<bool?>? isSecondaryIpEnabled;

  /// Creates a new [NetworkConfigurationResponse].
  /// [isSecondaryIpEnabled] Specifies whether a secondary IP address should be added to the network interface on all VMs of the SAP system being deployed
  new({pulumi.Input<bool?>? isSecondaryIpEnabled})
    : isSecondaryIpEnabled =
          isSecondaryIpEnabled ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isSecondaryIpEnabled': ?isSecondaryIpEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isSecondaryIpEnabled: pulumi.decodeOptionalInput(
        map['isSecondaryIpEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
