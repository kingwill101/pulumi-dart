// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FtpServerExternalConfig({
  /// A list of allowed IPv4 or IPv6 CIDR block ranges that can connect to this server.
  final pulumi.Input<List<String>?>? allowedCidrBlocks,

  /// (Output)
  /// The public IP address of the external load balancer for the SFTP server.
  final pulumi.Input<String?>? ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCidrBlocks': ?allowedCidrBlocks,
      'ipAddress': ?ipAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCidrBlocks: pulumi.decodeOptionalInput(
        map['allowedCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
