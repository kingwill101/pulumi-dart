// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_httpheader.dart';

/// HTTPGetAction describes an action based on HTTP Get requests.
class const GoogleCloudRunV2HTTPGetAction({
  /// Custom headers to set in the request. HTTP allows repeated headers.
  final pulumi.Input<List<GoogleCloudRunV2HTTPHeader>?>? httpHeaders,

  /// Path to access on the HTTP server. Defaults to '/'.
  final pulumi.Input<String?>? path,

  /// Port number to access on the container. Must be in the range 1 to 65535. If not specified, defaults to the exposed port of the container, which is the value of container.ports[0].containerPort.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudRunV2HTTPHeader>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV2HTTPHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': ?path,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) =>
            pulumi.decodeObjectList(value, GoogleCloudRunV2HTTPHeader.fromMap),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
