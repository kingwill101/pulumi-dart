// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpn_server_configuration_radius_client_root_certificate.dart';
import 'get_vpn_server_configuration_radius_server.dart';
import 'get_vpn_server_configuration_radius_server_root_certificate.dart';

class const GetVpnServerConfigurationRadius({
  /// One or more `clientRootCertificate` blocks as defined below.
  required final pulumi.Input<
    List<GetVpnServerConfigurationRadiusClientRootCertificate>
  >
  clientRootCertificates,

  /// One or more `serverRootCertificate` blocks as defined below.
  required final pulumi.Input<
    List<GetVpnServerConfigurationRadiusServerRootCertificate>
  >
  serverRootCertificates,

  /// One or more `server` blocks as defined below.
  required final pulumi.Input<List<GetVpnServerConfigurationRadiusServer>>
  servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientRootCertificates':
          pulumi.Input.mapInputValue<
            List<GetVpnServerConfigurationRadiusClientRootCertificate>,
            List<Map<String, dynamic>>
          >(
            clientRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpnServerConfigurationRadiusClientRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverRootCertificates':
          pulumi.Input.mapInputValue<
            List<GetVpnServerConfigurationRadiusServerRootCertificate>,
            List<Map<String, dynamic>>
          >(
            serverRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpnServerConfigurationRadiusServerRootCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servers':
          pulumi.Input.mapInputValue<
            List<GetVpnServerConfigurationRadiusServer>,
            List<Map<String, dynamic>>
          >(
            servers,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpnServerConfigurationRadiusServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientRootCertificates: pulumi.decodeInput(
        map['clientRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnServerConfigurationRadiusClientRootCertificate.fromMap,
        ),
      ),
      serverRootCertificates: pulumi.decodeInput(
        map['serverRootCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnServerConfigurationRadiusServerRootCertificate.fromMap,
        ),
      ),
      servers: pulumi.decodeInput(
        map['servers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnServerConfigurationRadiusServer.fromMap,
        ),
      ),
    );
  }
}
