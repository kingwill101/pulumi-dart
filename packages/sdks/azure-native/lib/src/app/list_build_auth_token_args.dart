// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_list_build_auth_token_args_doc}
/// Arguments for listBuildAuthToken.
/// {@endtemplate}
/// {@macro pulumi_app_list_build_auth_token_args_doc}
class const ListBuildAuthTokenArgs({
  /// The name of a build.
  required final pulumi.Input<String> buildName,

  /// The name of the builder.
  required final pulumi.Input<String> builderName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildName': buildName,
      'builderName': builderName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildName: pulumi.decodeInput(map['buildName'], pulumi.decodeString),
      builderName: pulumi.decodeInput(map['builderName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
