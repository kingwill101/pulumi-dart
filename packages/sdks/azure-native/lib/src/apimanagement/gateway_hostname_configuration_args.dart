// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_gateway_hostname_configuration_args_doc}
/// The set of arguments for GatewayHostnameConfiguration.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_gateway_hostname_configuration_args_doc}
class const GatewayHostnameConfigurationArgs({
  /// Identifier of Certificate entity that will be used for TLS connection establishment
  final pulumi.Input<String?>? certificateId,

  /// Gateway entity identifier. Must be unique in the current API Management service instance. Must not have value 'managed'
  required final pulumi.Input<String> gatewayId,

  /// Gateway hostname configuration identifier. Must be unique in the scope of parent Gateway entity.
  final pulumi.Input<String?>? hcId,

  /// Hostname value. Supports valid domain name, partial or full wildcard
  final pulumi.Input<String?>? hostname,

  /// Specifies if HTTP/2.0 is supported
  final pulumi.Input<bool?>? http2Enabled,

  /// Determines whether gateway requests client certificate
  final pulumi.Input<bool?>? negotiateClientCertificate,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Specifies if TLS 1.0 is supported
  final pulumi.Input<bool?>? tls10Enabled,

  /// Specifies if TLS 1.1 is supported
  final pulumi.Input<bool?>? tls11Enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'gatewayId': gatewayId,
      'hcId': ?hcId,
      'hostname': ?hostname,
      'http2Enabled': ?http2Enabled,
      'negotiateClientCertificate': ?negotiateClientCertificate,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'tls10Enabled': ?tls10Enabled,
      'tls11Enabled': ?tls11Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      hcId: pulumi.decodeOptionalInput(map['hcId'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      http2Enabled: pulumi.decodeOptionalInput(
        map['http2Enabled'],
        pulumi.decodeBool,
      ),
      negotiateClientCertificate: pulumi.decodeOptionalInput(
        map['negotiateClientCertificate'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      tls10Enabled: pulumi.decodeOptionalInput(
        map['tls10Enabled'],
        pulumi.decodeBool,
      ),
      tls11Enabled: pulumi.decodeOptionalInput(
        map['tls11Enabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
