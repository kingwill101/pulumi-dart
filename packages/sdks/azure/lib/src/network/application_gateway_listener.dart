// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayListener({
  /// The ID of the associated Frontend Configuration.
  final pulumi.Input<String?>? frontendIpConfigurationId,

  /// The Name of the Frontend IP Configuration used for this Listener.
  required final pulumi.Input<String> frontendIpConfigurationName,

  /// The ID of the associated Frontend Port.
  final pulumi.Input<String?>? frontendPortId,

  /// The Name of the Frontend Port use for this Listener.
  required final pulumi.Input<String> frontendPortName,

  /// A list of Hostname(s) should be used for this Listener. It allows special wildcard characters.
  ///
  /// &gt; **Note:** `hostNames` cannot be set when `protocol` is set to `Tcp`.
  final pulumi.Input<List<String>?>? hostNames,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The Name of the Listener.
  required final pulumi.Input<String> name,

  /// The Protocol to use for this Listener. Possible values are `Tcp`, and `Tls`.
  required final pulumi.Input<String> protocol,

  /// The ID of the associated SSL Certificate.
  final pulumi.Input<String?>? sslCertificateId,

  /// The name of the associated SSL Certificate which should be used for this Listener.
  ///
  /// &gt; **Note:** `sslCertificateName` must be set when `protocol` is set to `Tls`.
  final pulumi.Input<String?>? sslCertificateName,

  /// The ID of the associated SSL Profile.
  final pulumi.Input<String?>? sslProfileId,

  /// The name of the associated SSL Profile which should be used for this Listener.
  final pulumi.Input<String?>? sslProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frontendIpConfigurationId': ?frontendIpConfigurationId,
      'frontendIpConfigurationName': frontendIpConfigurationName,
      'frontendPortId': ?frontendPortId,
      'frontendPortName': frontendPortName,
      'hostNames': ?hostNames,
      'id': ?id,
      'name': name,
      'protocol': protocol,
      'sslCertificateId': ?sslCertificateId,
      'sslCertificateName': ?sslCertificateName,
      'sslProfileId': ?sslProfileId,
      'sslProfileName': ?sslProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frontendIpConfigurationId: pulumi.decodeOptionalInput(
        map['frontendIpConfigurationId'],
        pulumi.decodeString,
      ),
      frontendIpConfigurationName: pulumi.decodeInput(
        map['frontendIpConfigurationName'],
        pulumi.decodeString,
      ),
      frontendPortId: pulumi.decodeOptionalInput(
        map['frontendPortId'],
        pulumi.decodeString,
      ),
      frontendPortName: pulumi.decodeInput(
        map['frontendPortName'],
        pulumi.decodeString,
      ),
      hostNames: pulumi.decodeOptionalInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sslCertificateId: pulumi.decodeOptionalInput(
        map['sslCertificateId'],
        pulumi.decodeString,
      ),
      sslCertificateName: pulumi.decodeOptionalInput(
        map['sslCertificateName'],
        pulumi.decodeString,
      ),
      sslProfileId: pulumi.decodeOptionalInput(
        map['sslProfileId'],
        pulumi.decodeString,
      ),
      sslProfileName: pulumi.decodeOptionalInput(
        map['sslProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
