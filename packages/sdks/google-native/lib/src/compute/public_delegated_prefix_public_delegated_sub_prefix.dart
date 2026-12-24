// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_delegated_prefix_public_delegated_sub_prefix_mode.dart';

/// Represents a sub PublicDelegatedPrefix.
class const PublicDelegatedPrefixPublicDelegatedSubPrefix({
  /// The allocatable prefix length supported by this PublicDelegatedSubPrefix.
  final pulumi.Input<int?>? allocatablePrefixLength,

  /// Name of the project scoping this PublicDelegatedSubPrefix.
  final pulumi.Input<String?>? delegateeProject,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// The IP address range, in CIDR format, represented by this sub public delegated prefix.
  final pulumi.Input<String?>? ipCidrRange,

  /// Whether the sub prefix is delegated to create Address resources in the delegatee project.
  final pulumi.Input<bool?>? isAddress,

  /// The PublicDelegatedSubPrefix mode for IPv6 only.
  final pulumi.Input<PublicDelegatedPrefixPublicDelegatedSubPrefixMode?>? mode,

  /// The name of the sub public delegated prefix.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatablePrefixLength': ?allocatablePrefixLength,
      'delegateeProject': ?delegateeProject,
      'description': ?description,
      'ipCidrRange': ?ipCidrRange,
      'isAddress': ?isAddress,
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            PublicDelegatedPrefixPublicDelegatedSubPrefixMode,
            String
          >(mode, (value) => value.wireValue),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatablePrefixLength: pulumi.decodeOptionalInput(
        map['allocatablePrefixLength'],
        pulumi.decodeInt,
      ),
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
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        PublicDelegatedPrefixPublicDelegatedSubPrefixMode.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
