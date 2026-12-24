// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTargetSslProxy.
class const GetTargetSslProxyComputeBetaResult({
  /// URL of a certificate map that identifies a certificate map associated with the given target proxy. This field can only be set for global target proxies. If set, sslCertificates will be ignored. Accepted format is //certificatemanager.googleapis.com/projects/{project }/locations/{location}/certificateMaps/{resourceName}.
  final String? certificateMap,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Type of the resource. Always compute#targetSslProxy for target SSL proxies.
  final String? kind,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Specifies the type of proxy header to append before sending data to the backend, either NONE or PROXY_V1. The default is NONE.
  final String? proxyHeader,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// URL to the BackendService resource.
  final String? service,

  /// URLs to SslCertificate resources that are used to authenticate connections to Backends. At least one SSL certificate must be specified. Currently, you may specify up to 15 SSL certificates. sslCertificates do not apply when the load balancing scheme is set to INTERNAL_SELF_MANAGED.
  final List<String>? sslCertificates,

  /// URL of SslPolicy resource that will be associated with the TargetSslProxy resource. If not set, the TargetSslProxy resource will not have any SSL policy configured.
  final String? sslPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateMap': ?certificateMap,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'kind': ?kind,
      'name': ?name,
      'proxyHeader': ?proxyHeader,
      'selfLink': ?selfLink,
      'service': ?service,
      'sslCertificates': ?sslCertificates,
      'sslPolicy': ?sslPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateMap: pulumi.decodeOptional(
        map['certificateMap'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      proxyHeader: pulumi.decodeOptional(
        map['proxyHeader'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
      sslCertificates: pulumi.decodeOptional(
        map['sslCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sslPolicy: pulumi.decodeOptional(map['sslPolicy'], pulumi.decodeString),
    );
  }
}
