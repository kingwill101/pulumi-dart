// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_http_listener_custom_error_configuration.dart';

class const ApplicationGatewayHttpListener({
  /// One or more `customErrorConfiguration` blocks as defined below.
  final pulumi.Input<
    List<ApplicationGatewayHttpListenerCustomErrorConfiguration>?
  >?
  customErrorConfigurations,

  /// The ID of the Web Application Firewall Policy which should be used for this HTTP Listener.
  final pulumi.Input<String?>? firewallPolicyId,

  /// The ID of the associated Frontend Configuration.
  final pulumi.Input<String?>? frontendIpConfigurationId,

  /// The Name of the Frontend IP Configuration used for this HTTP Listener.
  required final pulumi.Input<String> frontendIpConfigurationName,

  /// The ID of the associated Frontend Port.
  final pulumi.Input<String?>? frontendPortId,

  /// The Name of the Frontend Port use for this HTTP Listener.
  required final pulumi.Input<String> frontendPortName,

  /// The Hostname which should be used for this HTTP Listener. Setting this value changes Listener Type to 'Multi site'.
  final pulumi.Input<String?>? hostName,

  /// A list of Hostname(s) should be used for this HTTP Listener. It allows special wildcard characters.
  ///
  /// &gt; **Note:** The `hostNames` and `hostName` are mutually exclusive and cannot both be set.
  final pulumi.Input<List<String>?>? hostNames,

  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The Name of the HTTP Listener.
  required final pulumi.Input<String> name,

  /// The Protocol to use for this HTTP Listener. Possible values are `Http` and `Https`.
  required final pulumi.Input<String> protocol,

  /// Should Server Name Indication be Required? Defaults to `false`.
  final pulumi.Input<bool?>? requireSni,

  /// The ID of the associated SSL Certificate.
  final pulumi.Input<String?>? sslCertificateId,

  /// The name of the associated SSL Certificate which should be used for this HTTP Listener.
  final pulumi.Input<String?>? sslCertificateName,

  /// The ID of the associated SSL Profile.
  final pulumi.Input<String?>? sslProfileId,

  /// The name of the associated SSL Profile which should be used for this HTTP Listener.
  final pulumi.Input<String?>? sslProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customErrorConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayHttpListenerCustomErrorConfiguration>,
            List<Map<String, dynamic>>
          >(
            customErrorConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayHttpListenerCustomErrorConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firewallPolicyId': ?firewallPolicyId,
      'frontendIpConfigurationId': ?frontendIpConfigurationId,
      'frontendIpConfigurationName': frontendIpConfigurationName,
      'frontendPortId': ?frontendPortId,
      'frontendPortName': frontendPortName,
      'hostName': ?hostName,
      'hostNames': ?hostNames,
      'id': ?id,
      'name': name,
      'protocol': protocol,
      'requireSni': ?requireSni,
      'sslCertificateId': ?sslCertificateId,
      'sslCertificateName': ?sslCertificateName,
      'sslProfileId': ?sslProfileId,
      'sslProfileName': ?sslProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customErrorConfigurations: pulumi.decodeOptionalInput(
        map['customErrorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayHttpListenerCustomErrorConfiguration.fromMap,
        ),
      ),
      firewallPolicyId: pulumi.decodeOptionalInput(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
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
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      hostNames: pulumi.decodeOptionalInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      requireSni: pulumi.decodeOptionalInput(
        map['requireSni'],
        pulumi.decodeBool,
      ),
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
