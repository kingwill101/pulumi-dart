// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchTemplateNetworkInterfaceEnaSrdSpecificationEnaSrdUdpSpecification({
  /// Whether to enable UDP traffic optimization through ENA Express. Requires `enaSrdEnabled` to be `true`.
  ///
  /// NOTE: ENA Express requires [specific instance types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/enhanced-networking-ena-express.html#ena-express-requirements) and minimum bandwidth of 25 Gbps.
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
