// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneVpc({
  /// ID of the VPC to associate.
  required final pulumi.Input<String> vpcId,

  /// Region of the VPC to associate. Defaults to AWS provider region.
  final pulumi.Input<String?>? vpcRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpcId': vpcId, 'vpcRegion': ?vpcRegion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
      vpcRegion: pulumi.decodeOptionalInput(
        map['vpcRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
