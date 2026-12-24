// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionNetworkEndpointGroupCloudRun({
  /// Cloud Run service is the main resource of Cloud Run.
  /// The service must be 1-63 characters long, and comply with RFC1035.
  /// Example value: "run-service".
  required final pulumi.Input<String> service,

  /// Cloud Run tag represents the "named-revision" to provide
  /// additional fine-grained traffic routing information.
  /// The tag must be 1-63 characters long, and comply with RFC1035.
  /// Example value: "revision-0010".
  required final pulumi.Input<String> tag,

  /// A template to parse service and tag fields from a request URL.
  /// URL mask allows for routing to multiple Run services without having
  /// to create multiple network endpoint groups and backend services.
  ///
  /// For example, request URLs "foo1.domain.com/bar1" and "foo1.domain.com/bar2"
  /// an be backed by the same Serverless Network Endpoint Group (NEG) with
  /// URL mask ".domain.com/". The URL mask will parse them to { service="bar1", tag="foo1" }
  /// and { service="bar2", tag="foo2" } respectively.
  required final pulumi.Input<String> urlMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'service': service,
      'tag': tag,
      'urlMask': urlMask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      urlMask: pulumi.decodeInput(map['urlMask'], pulumi.decodeString),
    );
  }
}
