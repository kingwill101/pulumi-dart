// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_partnerservices_v1alpha_encryption_info.dart';
import 'google_cloud_beyondcorp_partnerservices_v1alpha_routing_info.dart';
import 'google_cloud_beyondcorp_partnerservices_v1alpha_transport_info.dart';

/// {@template pulumi_beyondcorp_v1alpha_proxy_config_args_doc}
/// The set of arguments for ProxyConfig.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1alpha_proxy_config_args_doc}
class const ProxyConfigArgs({
  /// Optional. An arbitrary caller-provided name for the ProxyConfig. Cannot exceed 64 characters.
  final pulumi.Input<String?>? displayName,

  /// Optional. Information to encrypt JWT for the proxy server.
  final pulumi.Input<
    GoogleCloudBeyondcorpPartnerservicesV1alphaEncryptionInfo?
  >?
  encryptionInfo,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> partnerTenantId,

  /// The URI of the proxy server.
  required final pulumi.Input<String> proxyUri,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Routing info to direct traffic to the proxy server.
  required final pulumi.Input<
    GoogleCloudBeyondcorpPartnerservicesV1alphaRoutingInfo
  >
  routingInfo,

  /// Transport layer information to verify for the proxy server.
  required final pulumi.Input<
    GoogleCloudBeyondcorpPartnerservicesV1alphaTransportInfo
  >
  transportInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'encryptionInfo':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudBeyondcorpPartnerservicesV1alphaEncryptionInfo,
            Map<String, dynamic>
          >(encryptionInfo, (value) => value.toMap()),
      'organizationId': organizationId,
      'partnerTenantId': partnerTenantId,
      'proxyUri': proxyUri,
      'requestId': ?requestId,
      'routingInfo':
          pulumi.Input.mapInputValue<
            GoogleCloudBeyondcorpPartnerservicesV1alphaRoutingInfo,
            Map<String, dynamic>
          >(routingInfo, (value) => value.toMap()),
      'transportInfo':
          pulumi.Input.mapInputValue<
            GoogleCloudBeyondcorpPartnerservicesV1alphaTransportInfo,
            Map<String, dynamic>
          >(transportInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionInfo: pulumi.decodeOptionalObjectInput(
        map['encryptionInfo'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaEncryptionInfo.fromMap,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      partnerTenantId: pulumi.decodeInput(
        map['partnerTenantId'],
        pulumi.decodeString,
      ),
      proxyUri: pulumi.decodeInput(map['proxyUri'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      routingInfo: pulumi.decodeObjectInput(
        map['routingInfo'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaRoutingInfo.fromMap,
      ),
      transportInfo: pulumi.decodeObjectInput(
        map['transportInfo'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaTransportInfo.fromMap,
      ),
    );
  }
}
