// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of VpcConfiguration
class const VpcConfigurationResponse({
  /// If this field is specified, this access point will only allow connections from the specified VPC ID.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpcId': ?vpcId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
