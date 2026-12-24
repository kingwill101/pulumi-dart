// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification({
  /// Whether UDP traffic uses ENA Express.
  required final pulumi.Input<bool> enaSrdUdpEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enaSrdUdpEnabled': enaSrdUdpEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enaSrdUdpEnabled: pulumi.decodeInput(
        map['enaSrdUdpEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
