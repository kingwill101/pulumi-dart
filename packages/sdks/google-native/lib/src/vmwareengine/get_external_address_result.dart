// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getExternalAddress.
class const GetExternalAddressResult({
  /// Creation time of this resource.
  final String? createTime,

  /// User-provided description for this resource.
  final String? description,

  /// The external IP address of a workload VM.
  final String? externalIp,

  /// The internal IP address of a workload VM.
  final String? internalIp,

  /// The resource name of this external IP address. Resource names are schemeless URIs that follow the conventions in https://cloud.google.com/apis/design/resource_names. For example: `projects/my-project/locations/us-central1-a/privateClouds/my-cloud/externalAddresses/my-address`
  final String? name,

  /// The state of the resource.
  final String? state,

  /// System-generated unique identifier for the resource.
  final String? uid,

  /// Last update time of this resource.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'externalIp': ?externalIp,
      'internalIp': ?internalIp,
      'name': ?name,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      externalIp: pulumi.decodeOptional(map['externalIp'], pulumi.decodeString),
      internalIp: pulumi.decodeOptional(map['internalIp'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
