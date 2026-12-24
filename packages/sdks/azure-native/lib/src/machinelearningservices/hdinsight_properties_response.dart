// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_ssh_credentials_response.dart';

/// HDInsight compute properties
class const HDInsightPropertiesResponse({
  /// Public IP address of the master node of the cluster.
  final pulumi.Input<String?>? address,

  /// Admin credentials for master node of the cluster
  final pulumi.Input<VirtualMachineSshCredentialsResponse?>?
  administratorAccount,

  /// Port open for ssh connections on the master node of the cluster.
  final pulumi.Input<int?>? sshPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'administratorAccount':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineSshCredentialsResponse,
            Map<String, dynamic>
          >(administratorAccount, (value) => value.toMap()),
      'sshPort': ?sshPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      administratorAccount: pulumi.decodeOptionalObjectInput(
        map['administratorAccount'],
        VirtualMachineSshCredentialsResponse.fromMap,
      ),
      sshPort: pulumi.decodeOptionalInput(map['sshPort'], pulumi.decodeInt),
    );
  }
}
