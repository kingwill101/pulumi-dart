// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayBackend({
  /// Whether client IP preservation is enabled for the Backend Settings.
  required final pulumi.Input<bool> clientIpPreservationEnabled,

  /// The Hostname which is used for this HTTP Listener.
  required final pulumi.Input<String> hostName,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// Custom port which is used for probing the backend servers.
  required final pulumi.Input<int> port,

  /// The ID of the associated Probe.
  required final pulumi.Input<String> probeId,

  /// The name of the associated Probe.
  required final pulumi.Input<String> probeName,

  /// The Protocol used for this Probe.
  required final pulumi.Input<String> protocol,

  /// The request timeout in seconds for the Backend Settings.
  required final pulumi.Input<int> timeoutInSeconds,

  /// A list of `trustedRootCertificate` names.
  required final pulumi.Input<List<String>> trustedRootCertificateNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIpPreservationEnabled': clientIpPreservationEnabled,
      'hostName': hostName,
      'id': id,
      'name': name,
      'port': port,
      'probeId': probeId,
      'probeName': probeName,
      'protocol': protocol,
      'timeoutInSeconds': timeoutInSeconds,
      'trustedRootCertificateNames': trustedRootCertificateNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIpPreservationEnabled: pulumi.decodeInput(
        map['clientIpPreservationEnabled'],
        pulumi.decodeBool,
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      probeId: pulumi.decodeInput(map['probeId'], pulumi.decodeString),
      probeName: pulumi.decodeInput(map['probeName'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      timeoutInSeconds: pulumi.decodeInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      trustedRootCertificateNames: pulumi.decodeInput(
        map['trustedRootCertificateNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
