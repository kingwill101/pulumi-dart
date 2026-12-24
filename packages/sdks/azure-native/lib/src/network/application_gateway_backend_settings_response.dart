// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Backend address pool settings of an application gateway.
class const ApplicationGatewayBackendSettingsResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Server name indication to be sent to the backend servers for Tls protocol.
  final pulumi.Input<String?>? hostName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the backend settings that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Whether to pick server name indication from the host name of the backend server for Tls protocol. Default value is false.
  final pulumi.Input<bool?>? pickHostNameFromBackendAddress,

  /// The destination port on the backend.
  final pulumi.Input<int?>? port,

  /// Probe resource of an application gateway.
  final pulumi.Input<SubResourceResponse?>? probe,

  /// The protocol used to communicate with the backend.
  final pulumi.Input<String?>? protocol,

  /// The provisioning state of the backend HTTP settings resource.
  required final pulumi.Input<String> provisioningState,

  /// Connection timeout in seconds. Application Gateway will fail the request if response is not received within ConnectionTimeout. Acceptable values are from 1 second to 86400 seconds.
  final pulumi.Input<int?>? timeout,

  /// Array of references to application gateway trusted root certificates.
  final pulumi.Input<List<SubResourceResponse>?>? trustedRootCertificates,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'hostName': ?hostName,
      'id': ?id,
      'name': ?name,
      'pickHostNameFromBackendAddress': ?pickHostNameFromBackendAddress,
      'port': ?port,
      'probe':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(probe, (value) => value.toMap()),
      'protocol': ?protocol,
      'provisioningState': provisioningState,
      'timeout': ?timeout,
      'trustedRootCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            trustedRootCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pickHostNameFromBackendAddress: pulumi.decodeOptionalInput(
        map['pickHostNameFromBackendAddress'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      probe: pulumi.decodeOptionalObjectInput(
        map['probe'],
        SubResourceResponse.fromMap,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      trustedRootCertificates: pulumi.decodeOptionalInput(
        map['trustedRootCertificates'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
