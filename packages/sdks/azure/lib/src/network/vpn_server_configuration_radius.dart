// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_server_configuration_radius_client_root_certificate.dart';
import 'vpn_server_configuration_radius_server.dart';
import 'vpn_server_configuration_radius_server_root_certificate.dart';

class const VpnServerConfigurationRadius({
  /// One or more `clientRootCertificate` blocks as defined below.
  final pulumi.Input<List<VpnServerConfigurationRadiusClientRootCertificate>?>?
  clientRootCertificates,

  /// One or more `serverRootCertificate` blocks as defined below.
  final pulumi.Input<List<VpnServerConfigurationRadiusServerRootCertificate>?>?
  serverRootCertificates,

  /// One or more `server` blocks as defined below.
  final pulumi.Input<List<VpnServerConfigurationRadiusServer>?>? servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationRadiusClientRootCertificate>,
            List<Map<String, dynamic>>
          >(
            clientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationRadiusClientRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationRadiusServerRootCertificate>,
            List<Map<String, dynamic>>
          >(
            serverRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationRadiusServerRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servers':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnServerConfigurationRadiusServer>,
            List<Map<String, dynamic>>
          >(
            servers,
            (value) =>
                pulumi.Input.encodeList<
                  VpnServerConfigurationRadiusServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientRootCertificates: pulumi.decodeOptionalInput(
        map['clientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationRadiusClientRootCertificate.fromMap,
        ),
      ),
      serverRootCertificates: pulumi.decodeOptionalInput(
        map['serverRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationRadiusServerRootCertificate.fromMap,
        ),
      ),
      servers: pulumi.decodeOptionalInput(
        map['servers'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnServerConfigurationRadiusServer.fromMap,
        ),
      ),
    );
  }
}
