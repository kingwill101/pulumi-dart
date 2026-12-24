// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listBuildServiceBuilderDeployments.
class const ListBuildServiceBuilderDeploymentsResult({
  /// A list of deployment resource ids.
  final List<String>? deployments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deployments': ?deployments};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployments: pulumi.decodeOptional(
        map['deployments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
