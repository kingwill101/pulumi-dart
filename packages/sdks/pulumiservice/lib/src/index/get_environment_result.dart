// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEnvironment.
class const GetEnvironmentResult({
  /// The environment's UUID. Pass it as the `id` of an `environmentRules` entry in `buildRolePermissions`.
  final String? environmentId,

  /// The environment name.
  final String? name,

  /// The Pulumi Cloud organization that owns the environment.
  final String? organizationName,

  /// The ESC project the environment lives in.
  final String? projectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': ?environmentId,
      'name': ?name,
      'organizationName': ?organizationName,
      'projectName': ?projectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeOptional(
        map['environmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationName: pulumi.decodeOptional(
        map['organizationName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptional(
        map['projectName'],
        pulumi.decodeString,
      ),
    );
  }
}
