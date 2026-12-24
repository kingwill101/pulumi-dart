// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_inspection_configuration_tls_inspection_configuration_server_certificate_configuration_scope_destination.dart';
import 'tls_inspection_configuration_tls_inspection_configuration_server_certificate_configuration_scope_destination_port.dart';
import 'tls_inspection_configuration_tls_inspection_configuration_server_certificate_configuration_scope_source.dart';
import 'tls_inspection_configuration_tls_inspection_configuration_server_certificate_configuration_scope_source_port.dart';

class const TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScope({
  /// Set of configuration blocks describing the destination ports to inspect for. If not specified, this matches with any destination port. See `destinationPorts` Block below for details.
  final pulumi.Input<
    List<
      TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeDestinationPort
    >?
  >?
  destinationPorts,

  /// Set of configuration blocks describing the destination IP address and address ranges to inspect for, in CIDR notation. If not specified, this matches with any destination address. See `destination` Block below for details.
  required final pulumi.Input<
    List<
      TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeDestination
    >
  >
  destinations,

  /// Set of protocols to inspect for, specified using the protocol's assigned IP number (IANA). Network Firewall currently supports TCP only. Valid values: `6`
  required final pulumi.Input<List<int>> protocols,

  /// Set of configuration blocks describing the source ports to inspect for. If not specified, this matches with any source port. See `sourcePorts` Block below for details.
  final pulumi.Input<
    List<
      TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeSourcePort
    >?
  >?
  sourcePorts,

  /// Set of configuration blocks describing the source IP address and address ranges to inspect for, in CIDR notation. If not specified, this matches with any source address. See `source` Block below for details.
  final pulumi.Input<
    List<
      TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeSource
    >?
  >?
  sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeDestinationPort
            >,
            List<Map<String, dynamic>>
          >(
            destinationPorts,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeDestinationPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinations':
          pulumi.Input.mapInputValue<
            List<
              TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeDestination
            >,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocols': protocols,
      'sourcePorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeSourcePort
            >,
            List<Map<String, dynamic>>
          >(
            sourcePorts,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeSourcePort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeSource
            >,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeDestinationPort
              .fromMap,
        ),
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeDestination
              .fromMap,
        ),
      ),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      sourcePorts: pulumi.decodeOptionalInput(
        map['sourcePorts'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeSourcePort
              .fromMap,
        ),
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScopeSource
              .fromMap,
        ),
      ),
    );
  }
}
