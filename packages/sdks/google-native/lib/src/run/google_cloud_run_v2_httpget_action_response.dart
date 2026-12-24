// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_httpheader_response.dart';

/// HTTPGetAction describes an action based on HTTP Get requests.
class const GoogleCloudRunV2HTTPGetActionResponse({
  /// Custom headers to set in the request. HTTP allows repeated headers.
  required final pulumi.Input<List<GoogleCloudRunV2HTTPHeaderResponse>>
  httpHeaders,

  /// Path to access on the HTTP server. Defaults to '/'.
  required final pulumi.Input<String> path,

  /// Port number to access on the container. Must be in the range 1 to 65535. If not specified, defaults to the exposed port of the container, which is the value of container.ports[0].containerPort.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpHeaders':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRunV2HTTPHeaderResponse>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV2HTTPHeaderResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': path,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpHeaders: pulumi.decodeInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2HTTPHeaderResponse.fromMap,
        ),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
