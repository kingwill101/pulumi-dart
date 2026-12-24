// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_authorization_login_link_post_args_doc}
/// Arguments for getAuthorizationLoginLinkPost.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_authorization_login_link_post_args_doc}
class const GetAuthorizationLoginLinkPostArgs({
  /// Identifier of the authorization.
  required final pulumi.Input<String> authorizationId,

  /// Identifier of the authorization provider.
  required final pulumi.Input<String> authorizationProviderId,

  /// The redirect URL after login has completed.
  final pulumi.Input<String?>? postLoginRedirectUrl,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationId': authorizationId,
      'authorizationProviderId': authorizationProviderId,
      'postLoginRedirectUrl': ?postLoginRedirectUrl,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationId: pulumi.decodeInput(
        map['authorizationId'],
        pulumi.decodeString,
      ),
      authorizationProviderId: pulumi.decodeInput(
        map['authorizationProviderId'],
        pulumi.decodeString,
      ),
      postLoginRedirectUrl: pulumi.decodeOptionalInput(
        map['postLoginRedirectUrl'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
