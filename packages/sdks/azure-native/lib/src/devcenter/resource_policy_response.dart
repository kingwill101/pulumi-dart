// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A resource policy.
class const ResourcePolicyResponse({
  /// Optional. When specified, this expression is used to filter the resources.
  final pulumi.Input<String?>? filter,

  /// Resources that are included and shared as a part of a project policy.
  final pulumi.Input<String?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filter': ?filter, 'resources': ?resources};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        pulumi.decodeString,
      ),
    );
  }
}
