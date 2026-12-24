// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_peering_config.dart';

/// {@template pulumi_datastream_v1_private_connection_args_doc}
/// The set of arguments for PrivateConnection.
/// {@endtemplate}
/// {@macro pulumi_datastream_v1_private_connection_args_doc}
class const PrivateConnectionArgs({
  /// Display name.
  required final pulumi.Input<String> displayName,

  /// Optional. If set to true, will skip validations.
  final pulumi.Input<bool?>? force,

  /// Labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Required. The private connectivity identifier.
  required final pulumi.Input<String> privateConnectionId,
  final pulumi.Input<String?>? project,

  /// Optional. A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// VPC Peering Config.
  final pulumi.Input<VpcPeeringConfig?>? vpcPeeringConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'force': ?force,
      'labels': ?labels,
      'location': ?location,
      'privateConnectionId': privateConnectionId,
      'project': ?project,
      'requestId': ?requestId,
      'vpcPeeringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VpcPeeringConfig,
            Map<String, dynamic>
          >(vpcPeeringConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateConnectionId: pulumi.decodeInput(
        map['privateConnectionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      vpcPeeringConfig: pulumi.decodeOptionalObjectInput(
        map['vpcPeeringConfig'],
        VpcPeeringConfig.fromMap,
      ),
    );
  }
}
