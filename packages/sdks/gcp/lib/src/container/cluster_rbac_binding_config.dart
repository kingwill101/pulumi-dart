// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterRbacBindingConfig({
  /// Setting this to true will allow any ClusterRoleBinding and RoleBinding with subjects system:authenticated.
  final pulumi.Input<bool?>? enableInsecureBindingSystemAuthenticated,

  /// Setting this to true will allow any ClusterRoleBinding and RoleBinding with subjects system:anonymous or system:unauthenticated.
  final pulumi.Input<bool?>? enableInsecureBindingSystemUnauthenticated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableInsecureBindingSystemAuthenticated':
          ?enableInsecureBindingSystemAuthenticated,
      'enableInsecureBindingSystemUnauthenticated':
          ?enableInsecureBindingSystemUnauthenticated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInsecureBindingSystemAuthenticated: pulumi.decodeOptionalInput(
        map['enableInsecureBindingSystemAuthenticated'],
        pulumi.decodeBool,
      ),
      enableInsecureBindingSystemUnauthenticated: pulumi.decodeOptionalInput(
        map['enableInsecureBindingSystemUnauthenticated'],
        pulumi.decodeBool,
      ),
    );
  }
}
