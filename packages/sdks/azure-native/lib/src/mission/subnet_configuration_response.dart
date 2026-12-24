// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subnet Configuration
class const SubnetConfigurationResponse({
  /// Address prefix.
  required final pulumi.Input<String> addressPrefix,

  /// Network prefix size.
  required final pulumi.Input<int> networkPrefixSize,

  /// Network security group ID.
  required final pulumi.Input<String> networkSecurityGroupResourceId,

  /// Subnet delegation.
  final pulumi.Input<String?>? subnetDelegation,

  /// Subnet name.
  required final pulumi.Input<String> subnetName,

  /// Subnet Resource ID.
  required final pulumi.Input<String> subnetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': addressPrefix,
      'networkPrefixSize': networkPrefixSize,
      'networkSecurityGroupResourceId': networkSecurityGroupResourceId,
      'subnetDelegation': ?subnetDelegation,
      'subnetName': subnetName,
      'subnetResourceId': subnetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      networkPrefixSize: pulumi.decodeInput(
        map['networkPrefixSize'],
        pulumi.decodeInt,
      ),
      networkSecurityGroupResourceId: pulumi.decodeInput(
        map['networkSecurityGroupResourceId'],
        pulumi.decodeString,
      ),
      subnetDelegation: pulumi.decodeOptionalInput(
        map['subnetDelegation'],
        pulumi.decodeString,
      ),
      subnetName: pulumi.decodeInput(map['subnetName'], pulumi.decodeString),
      subnetResourceId: pulumi.decodeInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
