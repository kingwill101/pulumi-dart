// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDeploymentFrontendPublic({
  /// The list of Public IP Resource IDs for this NGINX Deployment.
  required final pulumi.Input<List<String>> ipAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddresses': ipAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
