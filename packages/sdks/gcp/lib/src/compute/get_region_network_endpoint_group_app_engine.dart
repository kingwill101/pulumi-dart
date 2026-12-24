// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionNetworkEndpointGroupAppEngine({
  /// Optional serving service.
  /// The service name must be 1-63 characters long, and comply with RFC1035.
  /// Example value: "default", "my-service".
  required final pulumi.Input<String> service,

  /// A template to parse service and version fields from a request URL.
  /// URL mask allows for routing to multiple App Engine services without
  /// having to create multiple Network Endpoint Groups and backend services.
  ///
  /// For example, the request URLs "foo1-dot-appname.appspot.com/v1" and
  /// "foo1-dot-appname.appspot.com/v2" can be backed by the same Serverless NEG with
  /// URL mask "-dot-appname.appspot.com/". The URL mask will parse
  /// them to { service = "foo1", version = "v1" } and { service = "foo1", version = "v2" } respectively.
  required final pulumi.Input<String> urlMask,

  /// Optional serving version.
  /// The version must be 1-63 characters long, and comply with RFC1035.
  /// Example value: "v1", "v2".
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'service': service,
      'urlMask': urlMask,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      urlMask: pulumi.decodeInput(map['urlMask'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
