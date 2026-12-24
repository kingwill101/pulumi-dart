// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a sub PublicDelegatedPrefix.
class const PublicDelegatedPrefixPublicDelegatedSubPrefixComputeBeta({
  /// Name of the project scoping this PublicDelegatedSubPrefix.
  final pulumi.Input<String?>? delegateeProject,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// The IP address range, in CIDR format, represented by this sub public delegated prefix.
  final pulumi.Input<String?>? ipCidrRange,

  /// Whether the sub prefix is delegated to create Address resources in the delegatee project.
  final pulumi.Input<bool?>? isAddress,

  /// The name of the sub public delegated prefix.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegateeProject': ?delegateeProject,
      'description': ?description,
      'ipCidrRange': ?ipCidrRange,
      'isAddress': ?isAddress,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegateeProject: pulumi.decodeOptionalInput(
        map['delegateeProject'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ipCidrRange: pulumi.decodeOptionalInput(
        map['ipCidrRange'],
        pulumi.decodeString,
      ),
      isAddress: pulumi.decodeOptionalInput(
        map['isAddress'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
