// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of PrivateIpAddressSpecification
class const PrivateIpAddressSpecificationResponse({
  /// Property primary
  final pulumi.Input<bool?>? primary,

  /// Property privateIpAddress
  final pulumi.Input<String?>? privateIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primary': ?primary,
      'privateIpAddress': ?privateIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
