// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageBuilderVpcConfig({
  /// Identifiers of the security groups for the image builder or image builder.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Identifier of the subnet to which a network interface is attached from the image builder instance.
  final pulumi.Input<List<String>?>? subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': ?subnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
