// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getHttpHealthCheck.
class const GetHttpHealthCheckResult({
  /// How often (in seconds) to send a health check. The default value is 5 seconds.
  final int? checkIntervalSec,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// A so-far unhealthy instance will be marked healthy after this many consecutive successes. The default value is 2.
  final int? healthyThreshold,

  /// The value of the host header in the HTTP health check request. If left empty (default value), the public IP on behalf of which this health check is performed will be used.
  final String? host,

  /// Type of the resource. Always compute#httpHealthCheck for HTTP health checks.
  final String? kind,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// The TCP port number for the HTTP health check request. The default value is 80.
  final int? port,

  /// The request path of the HTTP health check request. The default value is /. This field does not support query parameters. Must comply with RFC3986.
  final String? requestPath,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// How long (in seconds) to wait before claiming failure. The default value is 5 seconds. It is invalid for timeoutSec to have greater value than checkIntervalSec.
  final int? timeoutSec,

  /// A so-far healthy instance will be marked unhealthy after this many consecutive failures. The default value is 2.
  final int? unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkIntervalSec': ?checkIntervalSec,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'healthyThreshold': ?healthyThreshold,
      'host': ?host,
      'kind': ?kind,
      'name': ?name,
      'port': ?port,
      'requestPath': ?requestPath,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'timeoutSec': ?timeoutSec,
      'unhealthyThreshold': ?unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkIntervalSec: pulumi.decodeOptional(
        map['checkIntervalSec'],
        pulumi.decodeInt,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      healthyThreshold: pulumi.decodeOptional(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      requestPath: pulumi.decodeOptional(
        map['requestPath'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      timeoutSec: pulumi.decodeOptional(map['timeoutSec'], pulumi.decodeInt),
      unhealthyThreshold: pulumi.decodeOptional(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
