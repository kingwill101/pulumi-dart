// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_stream_http_cors.dart';

class const GetPipelineStreamHttp({
  /// Indicates that authentication is required for the HTTP endpoint.
  required final pulumi.Input<bool> authentication,

  /// Specifies the CORS options for the HTTP endpoint.
  required final pulumi.Input<GetPipelineStreamHttpCors> cors,

  /// Indicates that the HTTP endpoint is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': authentication,
      'cors':
          pulumi.Input.mapInputValue<
            GetPipelineStreamHttpCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeInput(
        map['authentication'],
        pulumi.decodeBool,
      ),
      cors: pulumi.decodeObjectInput(
        map['cors'],
        GetPipelineStreamHttpCors.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
