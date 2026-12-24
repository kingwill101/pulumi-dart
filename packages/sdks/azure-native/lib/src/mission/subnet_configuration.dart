// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subnet Configuration
class const SubnetConfiguration({
  /// Network prefix size.
  required final pulumi.Input<int> networkPrefixSize,

  /// Subnet delegation.
  final pulumi.Input<String?>? subnetDelegation,

  /// Subnet name.
  required final pulumi.Input<String> subnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkPrefixSize': networkPrefixSize,
      'subnetDelegation': ?subnetDelegation,
      'subnetName': subnetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkPrefixSize: pulumi.decodeInput(
        map['networkPrefixSize'],
        pulumi.decodeInt,
      ),
      subnetDelegation: pulumi.decodeOptionalInput(
        map['subnetDelegation'],
        pulumi.decodeString,
      ),
      subnetName: pulumi.decodeInput(map['subnetName'], pulumi.decodeString),
    );
  }
}
