// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_identity_provider_twitter_identity_provider_twitter_args_doc}
/// The set of arguments for IdentityProviderTwitter.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_identity_provider_twitter_identity_provider_twitter_args_doc}
class const IdentityProviderTwitterArgs({
  /// App Consumer API key for Twitter.
  required final pulumi.Input<String> apiKey,

  /// The Name of the API Management Service where this Twitter Identity Provider should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// App Consumer API secret key for Twitter.
  required final pulumi.Input<String> apiSecretKey,

  /// The Name of the Resource Group where the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'apiManagementName': apiManagementName,
      'apiSecretKey': apiSecretKey,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      apiSecretKey: pulumi.decodeInput(
        map['apiSecretKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
