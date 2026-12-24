// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentFrontendPublic({
  /// Specifies a list of Public IP Resource ID to this NGINX Deployment.
  final pulumi.Input<List<String>?>? ipAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddresses': ?ipAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
