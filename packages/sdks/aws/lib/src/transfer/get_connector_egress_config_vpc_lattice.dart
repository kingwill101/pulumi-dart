// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectorEgressConfigVpcLattice({
  /// Port number for connecting to the SFTP server through VPC Lattice.
  required final pulumi.Input<int> portNumber,

  /// ARN of the VPC Lattice Resource Configuration.
  required final pulumi.Input<String> resourceConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portNumber': portNumber,
      'resourceConfigurationArn': resourceConfigurationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portNumber: pulumi.decodeInput(map['portNumber'], pulumi.decodeInt),
      resourceConfigurationArn: pulumi.decodeInput(
        map['resourceConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
