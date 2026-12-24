// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterAuthenticatorGroupsConfig({
  /// The name of the RBAC security group for use with Google security groups in Kubernetes RBAC. Group name must be in format gke-security-groups@yourdomain.com.
  required final pulumi.Input<String> securityGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'securityGroup': securityGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroup: pulumi.decodeInput(
        map['securityGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
