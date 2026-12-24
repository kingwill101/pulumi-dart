// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_ssl_proxy_proxy_header_compute_beta.dart';

/// {@template pulumi_compute_beta_target_ssl_proxy_compute_beta_args_doc}
/// The set of arguments for TargetSslProxy.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_target_ssl_proxy_compute_beta_args_doc}
class const TargetSslProxyComputeBetaArgs({
  /// URL of a certificate map that identifies a certificate map associated with the given target proxy. This field can only be set for global target proxies. If set, sslCertificates will be ignored. Accepted format is //certificatemanager.googleapis.com/projects/{project }/locations/{location}/certificateMaps/{resourceName}.
  final pulumi.Input<String?>? certificateMap,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Specifies the type of proxy header to append before sending data to the backend, either NONE or PROXY_V1. The default is NONE.
  final pulumi.Input<TargetSslProxyProxyHeaderComputeBeta?>? proxyHeader,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// URL to the BackendService resource.
  final pulumi.Input<String?>? service,

  /// URLs to SslCertificate resources that are used to authenticate connections to Backends. At least one SSL certificate must be specified. Currently, you may specify up to 15 SSL certificates. sslCertificates do not apply when the load balancing scheme is set to INTERNAL_SELF_MANAGED.
  final pulumi.Input<List<String>?>? sslCertificates,

  /// URL of SslPolicy resource that will be associated with the TargetSslProxy resource. If not set, the TargetSslProxy resource will not have any SSL policy configured.
  final pulumi.Input<String?>? sslPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateMap': ?certificateMap,
      'description': ?description,
      'name': ?name,
      'project': ?project,
      'proxyHeader':
          ?pulumi.Input.mapOptionalInputValue<
            TargetSslProxyProxyHeaderComputeBeta,
            String
          >(proxyHeader, (value) => value.wireValue),
      'requestId': ?requestId,
      'service': ?service,
      'sslCertificates': ?sslCertificates,
      'sslPolicy': ?sslPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateMap: pulumi.decodeOptionalInput(
        map['certificateMap'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      proxyHeader: pulumi.decodeEnumOptionalInput(
        map['proxyHeader'],
        TargetSslProxyProxyHeaderComputeBeta.fromValue,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      sslCertificates: pulumi.decodeOptionalInput(
        map['sslCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sslPolicy: pulumi.decodeOptionalInput(
        map['sslPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
