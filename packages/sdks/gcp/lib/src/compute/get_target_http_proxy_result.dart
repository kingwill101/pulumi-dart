// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTargetHttpProxy.
class const GetTargetHttpProxyResult({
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
  final String? selfLink,
  final String? urlMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'selfLink': ?selfLink,
      'urlMap': ?urlMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      urlMap: pulumi.decodeOptional(map['urlMap'], pulumi.decodeString),
    );
  }
}
