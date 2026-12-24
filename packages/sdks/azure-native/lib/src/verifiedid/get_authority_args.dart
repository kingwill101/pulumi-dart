// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_verifiedid_get_authority_args_doc}
/// Arguments for getAuthority.
/// {@endtemplate}
/// {@macro pulumi_verifiedid_get_authority_args_doc}
class const GetAuthorityArgs({
  /// The ID of the authority
  required final pulumi.Input<String> authorityName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorityName': authorityName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorityName: pulumi.decodeInput(
        map['authorityName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
