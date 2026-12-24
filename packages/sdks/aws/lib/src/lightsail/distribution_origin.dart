// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionOrigin({
  /// Name of the origin resource. Your origin can be an instance with an attached static IP, a bucket, or a load balancer that has at least one instance attached to it.
  required final pulumi.Input<String> name,

  /// Protocol that your Amazon Lightsail distribution uses when establishing a connection with your origin to pull content.
  final pulumi.Input<String?>? protocolPolicy,

  /// AWS Region name of the origin resource.
  required final pulumi.Input<String> regionName,

  /// Lightsail resource type (e.g., Distribution).
  final pulumi.Input<String?>? resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'protocolPolicy': ?protocolPolicy,
      'regionName': regionName,
      'resourceType': ?resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocolPolicy: pulumi.decodeOptionalInput(
        map['protocolPolicy'],
        pulumi.decodeString,
      ),
      regionName: pulumi.decodeInput(map['regionName'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
