// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDirectoryConnectSetting({
  required final pulumi.Input<List<String>> availabilityZones,

  /// IP addresses of the AD Connector servers.
  required final pulumi.Input<List<String>> connectIps,

  /// DNS IP addresses of the domain to connect to.
  required final pulumi.Input<List<String>> customerDnsIps,

  /// Username corresponding to the password provided.
  required final pulumi.Input<String> customerUsername,

  /// Identifiers of the subnets for the connector servers (2 subnets in 2 different AZs).
  required final pulumi.Input<List<String>> subnetIds,

  /// ID of the VPC that the connector is in.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': availabilityZones,
      'connectIps': connectIps,
      'customerDnsIps': customerDnsIps,
      'customerUsername': customerUsername,
      'subnetIds': subnetIds,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectIps: pulumi.decodeInput(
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
