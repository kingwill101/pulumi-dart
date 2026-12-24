// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_spec_grpc_route_match_metadata.dart';

class const RouteSpecGrpcRouteMatch({
  /// Data to match from the gRPC request. See `spec.grpc_route.match.metadata` Block for details.
  final pulumi.Input<List<RouteSpecGrpcRouteMatchMetadata>?>? metadatas,

  /// Method name to match from the request. If you specify a name, you must also specify a `serviceName`.
  final pulumi.Input<String?>? methodName,

  /// Port number to match from the request.
  final pulumi.Input<int?>? port,

  /// Header value sent by the client must begin with the specified characters.
  final pulumi.Input<String?>? prefix,

  /// Fully qualified domain name for the service to match from the request.
  final pulumi.Input<String?>? serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteSpecGrpcRouteMatchMetadata>,
            List<Map<String, dynamic>>
          >(
            metadatas,
            (value) =>
                pulumi.Input.encodeList<
                  RouteSpecGrpcRouteMatchMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'methodName': ?methodName,
      'port': ?port,
      'prefix': ?prefix,
      'serviceName': ?serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadatas: pulumi.decodeOptionalInput(
        map['metadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          RouteSpecGrpcRouteMatchMetadata.fromMap,
        ),
      ),
      methodName: pulumi.decodeOptionalInput(
        map['methodName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
    );
  }
}
