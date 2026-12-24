// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AccessRules
class const AccessRulesResponse({
  /// A Boolean value that indicates whether the access control list (ACL) permissions that are applied to individual objects override the getObject option that is currently specified.
  final pulumi.Input<bool?>? allowPublicOverrides,

  /// Specifies the anonymous access to all objects in a bucket.
  final pulumi.Input<String?>? getObject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPublicOverrides': ?allowPublicOverrides,
      'getObject': ?getObject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPublicOverrides: pulumi.decodeOptionalInput(
        map['allowPublicOverrides'],
        pulumi.decodeBool,
      ),
      getObject: pulumi.decodeOptionalInput(
        map['getObject'],
        pulumi.decodeString,
      ),
    );
  }
}
