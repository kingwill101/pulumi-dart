// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification({
  /// Whether UDP traffic uses ENA Express. Requires `enaSrdEnabled` to be `true`.
  final pulumi.Input<bool?>? enaSrdUdpEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enaSrdUdpEnabled': ?enaSrdUdpEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enaSrdUdpEnabled: pulumi.decodeOptionalInput(
        map['enaSrdUdpEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
