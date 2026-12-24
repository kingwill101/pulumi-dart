// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryGroupRepository({
  /// Required. The Git branch pattern used for indexing in RE2 syntax.
  /// See https://github.com/google/re2/wiki/syntax for syntax.
  required final pulumi.Input<String> branchPattern,

  /// Required. The DeveloperConnect repository full resource name, relative resource name
  /// or resource URL to be indexed.
  required final pulumi.Input<String> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchPattern': branchPattern,
      'resource': resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchPattern: pulumi.decodeInput(
        map['branchPattern'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
    );
  }
}
