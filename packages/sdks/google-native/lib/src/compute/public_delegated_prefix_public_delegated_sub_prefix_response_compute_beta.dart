// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a sub PublicDelegatedPrefix.
class const PublicDelegatedPrefixPublicDelegatedSubPrefixResponseComputeBeta({
  /// Name of the project scoping this PublicDelegatedSubPrefix.
  required final pulumi.Input<String> delegateeProject,

  /// An optional description of this resource. Provide this property when you create the resource.
  required final pulumi.Input<String> description,

  /// The IP address range, in CIDR format, represented by this sub public delegated prefix.
  required final pulumi.Input<String> ipCidrRange,

  /// Whether the sub prefix is delegated to create Address resources in the delegatee project.
  required final pulumi.Input<bool> isAddress,

  /// The name of the sub public delegated prefix.
  required final pulumi.Input<String> name,

  /// The region of the sub public delegated prefix if it is regional. If absent, the sub prefix is global.
  required final pulumi.Input<String> region,

  /// The status of the sub public delegated prefix.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegateeProject': delegateeProject,
      'description': description,
      'ipCidrRange': ipCidrRange,
      'isAddress': isAddress,
      'name': name,
      'region': region,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegateeProject: pulumi.decodeInput(
        map['delegateeProject'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      ipCidrRange: pulumi.decodeInput(map['ipCidrRange'], pulumi.decodeString),
      isAddress: pulumi.decodeInput(map['isAddress'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
