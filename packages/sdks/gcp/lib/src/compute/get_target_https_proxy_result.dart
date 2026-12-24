// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTargetHttpsProxy.
class const GetTargetHttpsProxyResult({
  final List<String>? certificateManagerCertificates,
  final String? certificateMap,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final String? fingerprint,
  final int? httpKeepAliveTimeoutSec,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? project,
  final bool? proxyBind,
  final int? proxyId,
  final String? quicOverride,
  final String? selfLink,
  final String? serverTlsPolicy,
  final List<String>? sslCertificates,
  final String? sslPolicy,
  final String? tlsEarlyData,
  final String? urlMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateManagerCertificates': ?certificateManagerCertificates,
      'certificateMap': ?certificateMap,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'fingerprint': ?fingerprint,
      'httpKeepAliveTimeoutSec': ?httpKeepAliveTimeoutSec,
      'id': ?id,
      'name': ?name,
      'project': ?project,
      'proxyBind': ?proxyBind,
      'proxyId': ?proxyId,
      'quicOverride': ?quicOverride,
      'selfLink': ?selfLink,
      'serverTlsPolicy': ?serverTlsPolicy,
      'sslCertificates': ?sslCertificates,
      'sslPolicy': ?sslPolicy,
      'tlsEarlyData': ?tlsEarlyData,
      'urlMap': ?urlMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateManagerCertificates: pulumi.decodeOptional(
        map['certificateManagerCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certificateMap: pulumi.decodeOptional(
        map['certificateMap'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      httpKeepAliveTimeoutSec: pulumi.decodeOptional(
        map['httpKeepAliveTimeoutSec'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      proxyBind: pulumi.decodeOptional(map['proxyBind'], pulumi.decodeBool),
      proxyId: pulumi.decodeOptional(map['proxyId'], pulumi.decodeInt),
      quicOverride: pulumi.decodeOptional(
        map['quicOverride'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serverTlsPolicy: pulumi.decodeOptional(
        map['serverTlsPolicy'],
        pulumi.decodeString,
      ),
      sslCertificates: pulumi.decodeOptional(
        map['sslCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sslPolicy: pulumi.decodeOptional(map['sslPolicy'], pulumi.decodeString),
      tlsEarlyData: pulumi.decodeOptional(
        map['tlsEarlyData'],
        pulumi.decodeString,
      ),
      urlMap: pulumi.decodeOptional(map['urlMap'], pulumi.decodeString),
    );
  }
}
