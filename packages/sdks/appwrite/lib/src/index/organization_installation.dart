import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_installation_args.dart';
import 'organization_installation_state.dart';

class OrganizationInstallation extends pulumi.CustomResource {
  /// The ID of the app to install. Appwrite reports a disabled app as not found. Changing this forces a new resource to be created.
  late final pulumi.Output<String> appId;

  /// Authorization details granted to the app with the installation, as a JSON array of objects that each have a string `type` and fields the app defines, up to 16384 characters. Use jsonencode to build it. Changing it updates the installation in place, which also grants the scopes the app now asks for and revokes the app's access tokens for the organization. Defaults to none.
  late final pulumi.Output<String?> authorizationDetails;

  /// The installation creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> organizationId;

  /// The scopes granted to the app: those its installationScopes held when the installation was created or last updated.
  late final pulumi.Output<List<String>> scopes;

  /// The installation last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [OrganizationInstallation].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [OrganizationInstallation]. {@macro pulumi_index_organization_installation_organization_installation_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  OrganizationInstallation(
    String name, {
    OrganizationInstallationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/organizationInstallation:OrganizationInstallation',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    appId = registerOutput<String>('appId');
    authorizationDetails = registerOutput<String?>('authorizationDetails');
    createdAt = registerOutput<String>('createdAt');
    organizationId = registerOutput<String>('organizationId');
    scopes = registerOutput<List<String>>(
      'scopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [OrganizationInstallation] resource's state with the given [name] and [id].
  static OrganizationInstallation get(
    String name,
    pulumi.Input<String> id, {
    OrganizationInstallationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return OrganizationInstallation._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  OrganizationInstallation._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/organizationInstallation:OrganizationInstallation',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    appId = registerOutput<String>('appId');
    authorizationDetails = registerOutput<String?>('authorizationDetails');
    createdAt = registerOutput<String>('createdAt');
    organizationId = registerOutput<String>('organizationId');
    scopes = registerOutput<List<String>>(
      'scopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [OrganizationInstallation] resource.
  OrganizationInstallation.reference(String urn)
    : super(
        'appwrite:index/organizationInstallation:OrganizationInstallation',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    appId = registerOutput<String>('appId');
    authorizationDetails = registerOutput<String?>('authorizationDetails');
    createdAt = registerOutput<String>('createdAt');
    organizationId = registerOutput<String>('organizationId');
    scopes = registerOutput<List<String>>(
      'scopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }
}
