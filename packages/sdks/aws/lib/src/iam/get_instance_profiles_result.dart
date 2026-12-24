// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInstanceProfiles.
class const GetInstanceProfilesResult({
  /// Set of ARNs of instance profiles.
  final List<String>? arns,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of IAM instance profile names.
  final List<String>? names,

  /// Set of IAM instance profile paths.
  final List<String>? paths,
  final String? roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'id': ?id,
      'names': ?names,
      'paths': ?paths,
      'roleName': ?roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      paths: pulumi.decodeOptional(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleName: pulumi.decodeOptional(map['roleName'], pulumi.decodeString),
    );
  }
}
