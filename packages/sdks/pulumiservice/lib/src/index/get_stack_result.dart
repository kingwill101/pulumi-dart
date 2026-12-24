// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStack.
class const GetStackResult({
  /// The Pulumi Cloud organization name.
  final String? organizationName,

  /// The project name.
  final String? projectName,

  /// The stack's unique Pulumi Cloud identifier, which is distinct from the `organization/project/stack` name.
  final String? stackId,

  /// The stack name.
  final String? stackName,

  /// The stack's tags.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationName': ?organizationName,
      'projectName': ?projectName,
      'stackId': ?stackId,
      'stackName': ?stackName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationName: pulumi.decodeOptional(
        map['organizationName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptional(
        map['projectName'],
        pulumi.decodeString,
      ),
      stackId: pulumi.decodeOptional(map['stackId'], pulumi.decodeString),
      stackName: pulumi.decodeOptional(map['stackName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
