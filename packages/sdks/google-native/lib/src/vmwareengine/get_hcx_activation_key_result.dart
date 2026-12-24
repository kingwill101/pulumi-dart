// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getHcxActivationKey.
class const GetHcxActivationKeyResult({
  /// HCX activation key.
  final String? activationKey,

  /// Creation time of HCX activation key.
  final String? createTime,

  /// The resource name of this HcxActivationKey. Resource names are schemeless URIs that follow the conventions in https://cloud.google.com/apis/design/resource_names. For example: `projects/my-project/locations/us-central1/privateClouds/my-cloud/hcxActivationKeys/my-key`
  final String? name,

  /// State of HCX activation key.
  final String? state,

  /// System-generated unique identifier for the resource.
  final String? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationKey': ?activationKey,
      'createTime': ?createTime,
      'name': ?name,
      'state': ?state,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationKey: pulumi.decodeOptional(
        map['activationKey'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
    );
  }
}
