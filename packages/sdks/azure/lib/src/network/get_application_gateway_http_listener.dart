// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_http_listener_custom_error_configuration.dart';

class const GetApplicationGatewayHttpListener({
  /// One or more `customErrorConfiguration` blocks as defined below.
  required final pulumi.Input<
    List<GetApplicationGatewayHttpListenerCustomErrorConfiguration>
  >
  customErrorConfigurations,

  /// The ID of the Web Application Firewall Policy which is used as an HTTP Listener for this Path Rule.
  required final pulumi.Input<String> firewallPolicyId,

  /// The ID of the associated Frontend Configuration.
  required final pulumi.Input<String> frontendIpConfigurationId,

  /// The Name of the Frontend IP Configuration used for this Listener.
  required final pulumi.Input<String> frontendIpConfigurationName,

  /// The ID of the associated Frontend Port.
  required final pulumi.Input<String> frontendPortId,

  /// The Name of the Frontend Port used for this Listener.
  required final pulumi.Input<String> frontendPortName,

  /// The Hostname which is used for this HTTP Listener.
  required final pulumi.Input<String> hostName,

  /// A list of Hostname(s) used for this Listener.
  required final pulumi.Input<List<String>> hostNames,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// The Protocol used for this Probe.
  required final pulumi.Input<String> protocol,

  /// Is Server Name Indication required?
  required final pulumi.Input<bool> requireSni,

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
      'customErrorConfigurations':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewayHttpListenerCustomErrorConfiguration>,
            List<Map<String, dynamic>>
          >(
            customErrorConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewayHttpListenerCustomErrorConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firewallPolicyId': firewallPolicyId,
      'frontendIpConfigurationId': frontendIpConfigurationId,
      'frontendIpConfigurationName': frontendIpConfigurationName,
      'frontendPortId': frontendPortId,
      'frontendPortName': frontendPortName,
      'hostName': hostName,
      'hostNames': hostNames,
      'id': id,
      'name': name,
      'protocol': protocol,
      'requireSni': requireSni,
      'sslCertificateId': sslCertificateId,
      'sslCertificateName': sslCertificateName,
      'sslProfileId': sslProfileId,
      'sslProfileName': sslProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customErrorConfigurations: pulumi.decodeInput(
        map['customErrorConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewayHttpListenerCustomErrorConfiguration.fromMap,
        ),
      ),
      firewallPolicyId: pulumi.decodeInput(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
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
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      hostNames: pulumi.decodeInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      requireSni: pulumi.decodeInput(map['requireSni'], pulumi.decodeBool),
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
