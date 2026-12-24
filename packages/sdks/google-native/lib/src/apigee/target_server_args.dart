// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_tls_info.dart';
import 'target_server_protocol.dart';

/// {@template pulumi_apigee_v1_target_server_args_doc}
/// The set of arguments for TargetServer.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_target_server_args_doc}
class const TargetServerArgs({
  /// Optional. A human-readable description of this TargetServer.
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> environmentId,

  /// The host name this target connects to. Value must be a valid hostname as described by RFC-1123.
  required final pulumi.Input<String> host,

  /// Optional. Enabling/disabling a TargetServer is useful when TargetServers are used in load balancing configurations, and one or more TargetServers need to taken out of rotation periodically. Defaults to true.
  final pulumi.Input<bool?>? isEnabled,

  /// The resource id of this target server. Values must match the regular expression
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// The port number this target connects to on the given host. Value must be between 1 and 65535, inclusive.
  required final pulumi.Input<int> port,

  /// Immutable. The protocol used by this TargetServer.
  final pulumi.Input<TargetServerProtocol?>? protocol,

  /// Optional. Specifies TLS configuration info for this TargetServer. The JSON name is `sSLInfo` for legacy/backwards compatibility reasons -- Edge originally supported SSL, and the name is still used for TLS configuration.
  final pulumi.Input<GoogleCloudApigeeV1TlsInfo?>? sSLInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'environmentId': environmentId,
      'host': host,
      'isEnabled': ?isEnabled,
      'name': ?name,
      'organizationId': organizationId,
      'port': port,
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<TargetServerProtocol, String>(
            protocol,
            (value) => value.wireValue,
          ),
      'sSLInfo':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1TlsInfo,
            Map<String, dynamic>
          >(sSLInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeEnumOptionalInput(
        map['protocol'],
        TargetServerProtocol.fromValue,
      ),
      sSLInfo: pulumi.decodeOptionalObjectInput(
        map['sSLInfo'],
        GoogleCloudApigeeV1TlsInfo.fromMap,
      ),
    );
  }
}
