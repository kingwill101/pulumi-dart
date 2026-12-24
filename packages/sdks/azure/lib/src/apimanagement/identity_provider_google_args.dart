// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_identity_provider_google_identity_provider_google_args_doc}
/// The set of arguments for IdentityProviderGoogle.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_identity_provider_google_identity_provider_google_args_doc}
class const IdentityProviderGoogleArgs({
  /// The Name of the API Management Service where this Google Identity Provider should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// Client Id for Google Sign-in.
  required final pulumi.Input<String> clientId,

  /// Client secret for Google Sign-in.
  required final pulumi.Input<String> clientSecret,

  /// The Name of the Resource Group where the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
