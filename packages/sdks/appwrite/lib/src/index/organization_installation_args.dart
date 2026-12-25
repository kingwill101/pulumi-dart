import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_organization_installation_organization_installation_args_doc}
/// The set of arguments for OrganizationInstallation.
/// {@endtemplate}
/// {@macro pulumi_index_organization_installation_organization_installation_args_doc}
class const OrganizationInstallationArgs({
  /// The ID of the app to install. Appwrite reports a disabled app as not found. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appId,

  /// Authorization details granted to the app with the installation, as a JSON array of objects that each have a string `type` and fields the app defines, up to 16384 characters. Use jsonencode to build it. Changing it updates the installation in place, which also grants the scopes the app now asks for and revokes the app's access tokens for the organization. Defaults to none.
  final pulumi.Input<String?>? authorizationDetails,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'authorizationDetails': ?authorizationDetails,
      'organizationId': ?organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      authorizationDetails: pulumi.decodeOptionalInput(
        map['authorizationDetails'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
