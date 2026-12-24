// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegionTargetHttpProxy.
class const GetRegionTargetHttpProxyResult({
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final int? httpKeepAliveTimeoutSec,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? project,
  final int? proxyId,
  final String? region,
  final String? selfLink,
  final String? urlMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'httpKeepAliveTimeoutSec': ?httpKeepAliveTimeoutSec,
      'id': ?id,
      'name': ?name,
      'project': ?project,
      'proxyId': ?proxyId,
      'region': ?region,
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
      httpKeepAliveTimeoutSec: pulumi.decodeOptional(
        map['httpKeepAliveTimeoutSec'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      proxyId: pulumi.decodeOptional(map['proxyId'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      urlMap: pulumi.decodeOptional(map['urlMap'], pulumi.decodeString),
    );
  }
}
