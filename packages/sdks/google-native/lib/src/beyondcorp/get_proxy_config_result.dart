// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_partnerservices_v1alpha_encryption_info_response.dart';
import 'google_cloud_beyondcorp_partnerservices_v1alpha_routing_info_response.dart';
import 'google_cloud_beyondcorp_partnerservices_v1alpha_transport_info_response.dart';

/// Result data returned by getProxyConfig.
class const GetProxyConfigResult({
  /// Timestamp when the resource was created.
  final String? createTime,

  /// Optional. An arbitrary caller-provided name for the ProxyConfig. Cannot exceed 64 characters.
  final String? displayName,

  /// Optional. Information to encrypt JWT for the proxy server.
  final GoogleCloudBeyondcorpPartnerservicesV1alphaEncryptionInfoResponse?
  encryptionInfo,

  /// ProxyConfig resource name.
  final String? name,

  /// The URI of the proxy server.
  final String? proxyUri,

  /// Routing info to direct traffic to the proxy server.
  final GoogleCloudBeyondcorpPartnerservicesV1alphaRoutingInfoResponse?
  routingInfo,

  /// Transport layer information to verify for the proxy server.
  final GoogleCloudBeyondcorpPartnerservicesV1alphaTransportInfoResponse?
  transportInfo,

  /// Timestamp when the resource was last modified.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'encryptionInfo': ?encryptionInfo?.toMap(),
      'name': ?name,
      'proxyUri': ?proxyUri,
      'routingInfo': ?routingInfo?.toMap(),
      'transportInfo': ?transportInfo?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionInfo: pulumi.decodeNullableObject(
        map['encryptionInfo'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaEncryptionInfoResponse
            .fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      proxyUri: pulumi.decodeOptional(map['proxyUri'], pulumi.decodeString),
      routingInfo: pulumi.decodeNullableObject(
        map['routingInfo'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaRoutingInfoResponse.fromMap,
      ),
      transportInfo: pulumi.decodeNullableObject(
        map['transportInfo'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaTransportInfoResponse
            .fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
