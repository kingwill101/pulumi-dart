// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for returning group information from authenticators.
class const AuthenticatorGroupsConfigResponseContainerV1beta1({
  /// Whether this cluster should return group membership lookups during authentication using a group of security groups.
  required final pulumi.Input<bool> enabled,

  /// The name of the security group-of-groups to be used. Only relevant if enabled = true.
  required final pulumi.Input<String> securityGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'securityGroup': securityGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      securityGroup: pulumi.decodeInput(
        map['securityGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
