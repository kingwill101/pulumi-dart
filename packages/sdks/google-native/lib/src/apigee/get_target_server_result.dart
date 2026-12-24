// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_tls_info_response.dart';

/// Result data returned by getTargetServer.
class const GetTargetServerResult({
  /// Optional. A human-readable description of this TargetServer.
  final String? description,

  /// The host name this target connects to. Value must be a valid hostname as described by RFC-1123.
  final String? host,

  /// Optional. Enabling/disabling a TargetServer is useful when TargetServers are used in load balancing configurations, and one or more TargetServers need to taken out of rotation periodically. Defaults to true.
  final bool? isEnabled,

  /// The resource id of this target server. Values must match the regular expression
  final String? name,

  /// The port number this target connects to on the given host. Value must be between 1 and 65535, inclusive.
  final int? port,

  /// Immutable. The protocol used by this TargetServer.
  final String? protocol,

  /// Optional. Specifies TLS configuration info for this TargetServer. The JSON name is `sSLInfo` for legacy/backwards compatibility reasons -- Edge originally supported SSL, and the name is still used for TLS configuration.
  final GoogleCloudApigeeV1TlsInfoResponse? sSLInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'host': ?host,
      'isEnabled': ?isEnabled,
      'name': ?name,
      'port': ?port,
      'protocol': ?protocol,
      'sSLInfo': ?sSLInfo?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      isEnabled: pulumi.decodeOptional(map['isEnabled'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      sSLInfo: pulumi.decodeNullableObject(
        map['sSLInfo'],
        GoogleCloudApigeeV1TlsInfoResponse.fromMap,
      ),
    );
  }
}
