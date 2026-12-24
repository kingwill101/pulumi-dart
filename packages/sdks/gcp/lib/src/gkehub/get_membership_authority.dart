// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMembershipAuthority({
  /// A JSON Web Token (JWT) issuer URI. 'issuer' must start with 'https://' and // be a valid
  /// with length &lt;2000 characters. For example: 'https://container.googleapis.com/v1/projects/my-project/locations/us-west1/clusters/my-cluster'. If the cluster is provisioned with Terraform, this is '"https://container.googleapis.com/v1/${google_container_cluster.my-cluster.id}"'.
  required final pulumi.Input<String> issuer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'issuer': issuer};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString));
  }
}
