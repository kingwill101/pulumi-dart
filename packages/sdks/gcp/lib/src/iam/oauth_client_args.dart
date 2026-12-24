// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_oauth_client_oauth_client_args_doc}
/// The set of arguments for OauthClient.
/// {@endtemplate}
/// {@macro pulumi_iam_oauth_client_oauth_client_args_doc}
class const OauthClientArgs({
  /// Required. The list of OAuth grant types is allowed for the OauthClient.
  required final pulumi.Input<List<String>> allowedGrantTypes,

  /// Required. The list of redirect uris that is allowed to redirect back
  /// when authorization process is completed.
  required final pulumi.Input<List<String>> allowedRedirectUris,

  /// Required. The list of scopes that the OauthClient is allowed to request during
  /// OAuth flows.
  /// The following scopes are supported:
  /// * `https://www.googleapis.com/auth/cloud-platform`: See, edit, configure,
  /// and delete your Google Cloud data and see the email address for your Google
  /// Account.
  required final pulumi.Input<List<String>> allowedScopes,

  /// Immutable. The type of OauthClient. Either public or private.
  /// For private clients, the client secret can be managed using the dedicated
  /// OauthClientCredential resource.
  /// Possible values:
  /// CLIENT_TYPE_UNSPECIFIED
  /// PUBLIC_CLIENT
  /// CONFIDENTIAL_CLIENT
  final pulumi.Input<String?>? clientType,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A user-specified description of the OauthClient.
  /// Cannot exceed 256 characters.
  final pulumi.Input<String?>? description,

  /// Whether the OauthClient is disabled. You cannot use a disabled OAuth
  /// client.
  final pulumi.Input<bool?>? disabled,

  /// A user-specified display name of the OauthClient.
  /// Cannot exceed 32 characters.
  final pulumi.Input<String?>? displayName,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Required. The ID to use for the OauthClient, which becomes the final component of
  /// the resource name. This value should be a string of 6 to 63 lowercase
  /// letters, digits, or hyphens. It must start with a letter, and cannot have a
  /// trailing hyphen. The prefix `gcp-` is reserved for use by Google, and may
  /// not be specified.
  required final pulumi.Input<String> oauthClientId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedGrantTypes': allowedGrantTypes,
      'allowedRedirectUris': allowedRedirectUris,
      'allowedScopes': allowedScopes,
      'clientType': ?clientType,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disabled': ?disabled,
      'displayName': ?displayName,
      'location': location,
      'oauthClientId': oauthClientId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedGrantTypes: pulumi.decodeInput(
        map['allowedGrantTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedRedirectUris: pulumi.decodeInput(
        map['allowedRedirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedScopes: pulumi.decodeInput(
        map['allowedScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      oauthClientId: pulumi.decodeInput(
        map['oauthClientId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
