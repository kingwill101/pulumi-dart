// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_spec_grpc_route_match_metadata.dart';

class const GetRouteSpecGrpcRouteMatch({
  required final pulumi.Input<List<GetRouteSpecGrpcRouteMatchMetadata>>
  metadatas,
  required final pulumi.Input<String> methodName,
  required final pulumi.Input<int> port,
  required final pulumi.Input<String> prefix,
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadatas':
          pulumi.Input.mapInputValue<
            List<GetRouteSpecGrpcRouteMatchMetadata>,
            List<Map<String, dynamic>>
          >(
            metadatas,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouteSpecGrpcRouteMatchMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'methodName': methodName,
      'port': port,
      'prefix': prefix,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadatas: pulumi.decodeInput(
        map['metadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteSpecGrpcRouteMatchMetadata.fromMap,
        ),
      ),
      methodName: pulumi.decodeInput(map['methodName'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
