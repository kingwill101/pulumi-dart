// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayListener({
  /// The ID of the associated Frontend Configuration.
  required final pulumi.Input<String> frontendIpConfigurationId,

  /// The Name of the Frontend IP Configuration used for this Listener.
  required final pulumi.Input<String> frontendIpConfigurationName,

  /// The ID of the associated Frontend Port.
  required final pulumi.Input<String> frontendPortId,

  /// The Name of the Frontend Port used for this Listener.
  required final pulumi.Input<String> frontendPortName,

  /// A list of Hostname(s) used for this Listener.
  required final pulumi.Input<List<String>> hostNames,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The Protocol used for this Probe.
  required final pulumi.Input<String> protocol,

  /// The ID of the associated SSL Certificate.
  required final pulumi.Input<String> sslCertificateId,

  /// The name of the associated SSL Certificate which is used for this Listener.
  required final pulumi.Input<String> sslCertificateName,

  /// The ID of the associated SSL Profile.
  required final pulumi.Input<String> sslProfileId,

  /// The name of the associated SSL Profile which is used for this Listener.
  required final pulumi.Input<String> sslProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frontendIpConfigurationId': frontendIpConfigurationId,
      'frontendIpConfigurationName': frontendIpConfigurationName,
      'frontendPortId': frontendPortId,
      'frontendPortName': frontendPortName,
      'hostNames': hostNames,
      'id': id,
      'name': name,
      'protocol': protocol,
      'sslCertificateId': sslCertificateId,
      'sslCertificateName': sslCertificateName,
      'sslProfileId': sslProfileId,
      'sslProfileName': sslProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frontendIpConfigurationId: pulumi.decodeInput(
        map['frontendIpConfigurationId'],
        pulumi.decodeString,
      ),
      frontendIpConfigurationName: pulumi.decodeInput(
        map['frontendIpConfigurationName'],
        pulumi.decodeString,
      ),
      frontendPortId: pulumi.decodeInput(
        map['frontendPortId'],
        pulumi.decodeString,
      ),
      frontendPortName: pulumi.decodeInput(
        map['frontendPortName'],
        pulumi.decodeString,
      ),
      hostNames: pulumi.decodeInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sslCertificateId: pulumi.decodeInput(
        map['sslCertificateId'],
        pulumi.decodeString,
      ),
      sslCertificateName: pulumi.decodeInput(
        map['sslCertificateName'],
        pulumi.decodeString,
      ),
      sslProfileId: pulumi.decodeInput(
        map['sslProfileId'],
        pulumi.decodeString,
      ),
      sslProfileName: pulumi.decodeInput(
        map['sslProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
