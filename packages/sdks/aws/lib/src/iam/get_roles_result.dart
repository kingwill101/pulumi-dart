// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRoles.
class const GetRolesResult({
  /// Set of ARNs of the matched IAM roles.
  final List<String>? arns,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? nameRegex,

  /// Set of Names of the matched IAM roles.
  final List<String>? names,
  final String? pathPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'id': ?id,
      'nameRegex': ?nameRegex,
      'names': ?names,
      'pathPrefix': ?pathPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      nameRegex: pulumi.decodeOptional(map['nameRegex'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pathPrefix: pulumi.decodeOptional(map['pathPrefix'], pulumi.decodeString),
    );
  }
}
