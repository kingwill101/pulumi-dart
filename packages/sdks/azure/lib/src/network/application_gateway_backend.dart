// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayBackend({
  /// Whether client IP preservation is enabled for this Backend Settings Collection. Defaults to `false`.
  final pulumi.Input<bool?>? clientIpPreservationEnabled,

  /// Host header to be sent to the backend servers. Can only be set when `protocol` is `Tls`.
  final pulumi.Input<String?>? hostName,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The name of the Backend Settings Collection.
  required final pulumi.Input<String> name,

  /// The port which should be used for this Backend Settings Collection.
  required final pulumi.Input<int> port,

  /// The ID of the associated Probe.
  final pulumi.Input<String?>? probeId,

  /// The name of an associated Probe.
  final pulumi.Input<String?>? probeName,

  /// The Protocol which should be used. Possible values are `Tcp` and `Tls`.
  required final pulumi.Input<String> protocol,

  /// The connection timeout in seconds. Possible values range between `1` and `86400`. Defaults to `30`.
  final pulumi.Input<int?>? timeoutInSeconds,

  /// A list of `trustedRootCertificate` names.
  final pulumi.Input<List<String>?>? trustedRootCertificateNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIpPreservationEnabled': ?clientIpPreservationEnabled,
      'hostName': ?hostName,
      'id': ?id,
      'name': name,
      'port': port,
      'probeId': ?probeId,
      'probeName': ?probeName,
      'protocol': protocol,
      'timeoutInSeconds': ?timeoutInSeconds,
      'trustedRootCertificateNames': ?trustedRootCertificateNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIpPreservationEnabled: pulumi.decodeOptionalInput(
        map['clientIpPreservationEnabled'],
        pulumi.decodeBool,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      probeId: pulumi.decodeOptionalInput(map['probeId'], pulumi.decodeString),
      probeName: pulumi.decodeOptionalInput(
        map['probeName'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      trustedRootCertificateNames: pulumi.decodeOptionalInput(
        map['trustedRootCertificateNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
