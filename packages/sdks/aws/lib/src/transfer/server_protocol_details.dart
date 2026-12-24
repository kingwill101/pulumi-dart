// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerProtocolDetails({
  /// Transport method for the AS2 messages. Currently, only `HTTP` is supported.
  final pulumi.Input<List<String>?>? as2Transports,

  /// Passive mode, for FTP and FTPS protocols. Enter a single IPv4 address, such as the public IP address of a firewall, router, or load balancer.
  final pulumi.Input<String?>? passiveIp,

  /// Use to ignore the error that is generated when the client attempts to use `SETSTAT` on a file you are uploading to an S3 bucket. Valid values: `DEFAULT`, `ENABLE_NO_OP`.
  final pulumi.Input<String?>? setStatOption,

  /// Property used with Transfer Family servers that use the FTPS protocol. Provides a mechanism to resume or share a negotiated secret key between the control and data connection for an FTPS session. Valid values: `DISABLED`, `ENABLED`, `ENFORCED`.
  final pulumi.Input<String?>? tlsSessionResumptionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'as2Transports': ?as2Transports,
      'passiveIp': ?passiveIp,
      'setStatOption': ?setStatOption,
      'tlsSessionResumptionMode': ?tlsSessionResumptionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      as2Transports: pulumi.decodeOptionalInput(
        map['as2Transports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      passiveIp: pulumi.decodeOptionalInput(
        map['passiveIp'],
        pulumi.decodeString,
      ),
      setStatOption: pulumi.decodeOptionalInput(
        map['setStatOption'],
        pulumi.decodeString,
      ),
      tlsSessionResumptionMode: pulumi.decodeOptionalInput(
        map['tlsSessionResumptionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
