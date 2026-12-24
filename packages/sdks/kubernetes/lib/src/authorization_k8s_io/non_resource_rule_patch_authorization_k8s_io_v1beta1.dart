// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NonResourceRule holds information that describes a rule for the non-resource
class const NonResourceRulePatchAuthorizationK8sIoV1beta1({
  /// NonResourceURLs is a set of partial urls that a user should have access to.  *s are allowed, but only as the full, final step in the path.  "*" means all.
  final pulumi.Input<List<String>?>? nonResourceURLs,

  /// Verb is a list of kubernetes non-resource API verbs, like: get, post, put, delete, patch, head, options.  "*" means all.
  final pulumi.Input<List<String>?>? verbs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonResourceURLs': ?nonResourceURLs,
      'verbs': ?verbs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonResourceURLs: pulumi.decodeOptionalInput(
        map['nonResourceURLs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verbs: pulumi.decodeOptionalInput(
        map['verbs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
