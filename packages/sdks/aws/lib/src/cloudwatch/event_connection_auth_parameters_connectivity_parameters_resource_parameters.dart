// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventConnectionAuthParametersConnectivityParametersResourceParameters({
  final pulumi.Input<String?>? resourceAssociationArn,

  /// ARN of the Amazon VPC Lattice resource configuration for the resource endpoint.
  required final pulumi.Input<String> resourceConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceAssociationArn': ?resourceAssociationArn,
      'resourceConfigurationArn': resourceConfigurationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceAssociationArn: pulumi.decodeOptionalInput(
        map['resourceAssociationArn'],
        pulumi.decodeString,
      ),
      resourceConfigurationArn: pulumi.decodeInput(
        map['resourceConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
