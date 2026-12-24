// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrossAccountAttachmentResource({
  /// IP address range, in CIDR format, that is specified as resource.
  final pulumi.Input<String?>? cidrBlock,

  /// Endpoint ID for the endpoint that is specified as a AWS resource.
  final pulumi.Input<String?>? endpointId,

  /// AWS Region where a shared endpoint resource is located.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': ?cidrBlock,
      'endpointId': ?endpointId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      endpointId: pulumi.decodeOptionalInput(
        map['endpointId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
