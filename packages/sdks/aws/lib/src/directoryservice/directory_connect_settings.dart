// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DirectoryConnectSettings({
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The IP addresses of the AD Connector servers.
  final pulumi.Input<List<String>?>? connectIps,

  /// The DNS IP addresses of the domain to connect to.
  required final pulumi.Input<List<String>> customerDnsIps,

  /// The username corresponding to the password provided.
  required final pulumi.Input<String> customerUsername,

  /// The identifiers of the subnets for the directory servers (2 subnets in 2 different AZs).
  required final pulumi.Input<List<String>> subnetIds,

  /// The identifier of the VPC that the directory is in.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'connectIps': ?connectIps,
      'customerDnsIps': customerDnsIps,
      'customerUsername': customerUsername,
      'subnetIds': subnetIds,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectIps: pulumi.decodeOptionalInput(
        map['connectIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customerDnsIps: pulumi.decodeInput(
        map['customerDnsIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customerUsername: pulumi.decodeInput(
        map['customerUsername'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
