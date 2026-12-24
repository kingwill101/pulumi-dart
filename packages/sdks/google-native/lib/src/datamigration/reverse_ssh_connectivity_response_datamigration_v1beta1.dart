// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details needed to configure a reverse SSH tunnel between the source and destination databases. These details will be used when calling the generateSshScript method (see https://cloud.google.com/database-migration/docs/reference/rest/v1beta1/projects.locations.migrationJobs/generateSshScript) to produce the script that will help set up the reverse SSH tunnel, and to set up the VPC peering between the Cloud SQL private network and the VPC.
class const ReverseSshConnectivityResponseDatamigrationV1beta1({
  /// The name of the virtual machine (Compute Engine) used as the bastion server for the SSH tunnel.
  required final pulumi.Input<String> vm,

  /// The IP of the virtual machine (Compute Engine) used as the bastion server for the SSH tunnel.
  required final pulumi.Input<String> vmIp,

  /// The forwarding port of the virtual machine (Compute Engine) used as the bastion server for the SSH tunnel.
  required final pulumi.Input<int> vmPort,

  /// The name of the VPC to peer with the Cloud SQL private network.
  required final pulumi.Input<String> vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vm': vm,
      'vmIp': vmIp,
      'vmPort': vmPort,
      'vpc': vpc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vm: pulumi.decodeInput(map['vm'], pulumi.decodeString),
      vmIp: pulumi.decodeInput(map['vmIp'], pulumi.decodeString),
      vmPort: pulumi.decodeInput(map['vmPort'], pulumi.decodeInt),
      vpc: pulumi.decodeInput(map['vpc'], pulumi.decodeString),
    );
  }
}
