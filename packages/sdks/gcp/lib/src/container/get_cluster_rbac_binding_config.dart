// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterRbacBindingConfig({
  /// Setting this to true will allow any ClusterRoleBinding and RoleBinding with subjects system:authenticated.
  required final pulumi.Input<bool> enableInsecureBindingSystemAuthenticated,

  /// Setting this to true will allow any ClusterRoleBinding and RoleBinding with subjects system:anonymous or system:unauthenticated.
  required final pulumi.Input<bool> enableInsecureBindingSystemUnauthenticated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableInsecureBindingSystemAuthenticated':
          enableInsecureBindingSystemAuthenticated,
      'enableInsecureBindingSystemUnauthenticated':
          enableInsecureBindingSystemUnauthenticated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInsecureBindingSystemAuthenticated: pulumi.decodeInput(
        map['enableInsecureBindingSystemAuthenticated'],
        pulumi.decodeBool,
      ),
      enableInsecureBindingSystemUnauthenticated: pulumi.decodeInput(
        map['enableInsecureBindingSystemUnauthenticated'],
        pulumi.decodeBool,
      ),
    );
  }
}
