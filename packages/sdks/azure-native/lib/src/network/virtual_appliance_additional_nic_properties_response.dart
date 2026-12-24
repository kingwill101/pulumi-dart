// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Virtual Appliance Additional NIC properties.
class const VirtualApplianceAdditionalNicPropertiesResponse({
  /// Flag (true or false) for Intent for Public Ip on additional nic
  final pulumi.Input<bool?>? hasPublicIp,

  /// Name of additional nic
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hasPublicIp': ?hasPublicIp, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hasPublicIp: pulumi.decodeOptionalInput(
        map['hasPublicIp'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
