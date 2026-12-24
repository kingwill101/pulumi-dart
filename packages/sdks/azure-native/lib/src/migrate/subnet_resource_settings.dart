// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nsg_reference.dart';

/// Defines the virtual network subnets resource settings.
class const SubnetResourceSettings({
  /// Gets or sets address prefix for the subnet.
  final pulumi.Input<String?>? addressPrefix,

  /// Gets or sets the Subnet name.
  final pulumi.Input<String?>? name,

  /// Defines reference to NSG.
  final pulumi.Input<NsgReference?>? networkSecurityGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'name': ?name,
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            NsgReference,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NsgReference.fromMap,
      ),
    );
  }
}
