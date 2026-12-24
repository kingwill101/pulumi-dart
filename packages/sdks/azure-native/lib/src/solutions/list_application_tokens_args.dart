// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_solutions_list_application_tokens_args_doc}
/// Arguments for listApplicationTokens.
/// {@endtemplate}
/// {@macro pulumi_solutions_list_application_tokens_args_doc}
class const ListApplicationTokensArgs({
  /// The name of the managed application.
  required final pulumi.Input<String> applicationName,

  /// The authorization audience.
  final pulumi.Input<String?>? authorizationAudience,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The user assigned identities.
  final pulumi.Input<List<String>?>? userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'authorizationAudience': ?authorizationAudience,
      'resourceGroupName': resourceGroupName,
      'userAssignedIdentities': ?userAssignedIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      authorizationAudience: pulumi.decodeOptionalInput(
        map['authorizationAudience'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
