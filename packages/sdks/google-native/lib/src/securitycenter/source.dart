import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_args.dart';

/// Creates a source.
/// Note - this resource's API doesn't support deletion. When deleted, the resource will persist
/// on Google Cloud even though it will be deleted from Pulumi state.
class Source extends pulumi.CustomResource {
  /// The canonical name of the finding source. It's either "organizations/{organization_id}/sources/{source_id}", "folders/{folder_id}/sources/{source_id}", or "projects/{project_number}/sources/{source_id}", depending on the closest CRM ancestor of the resource associated with the finding.
  late final pulumi.Output<String> canonicalName;

  /// The description of the source (max of 1024 characters). Example: "Web Security Scanner is a web security scanner for common vulnerabilities in App Engine applications. It can automatically scan and detect four common vulnerabilities, including cross-site-scripting (XSS), Flash injection, mixed content (HTTP in HTTPS), and outdated or insecure libraries."
  late final pulumi.Output<String> description;

  /// The source's display name. A source's display name must be unique amongst its siblings, for example, two sources with the same parent can't share the same display name. The display name must have a length between 1 and 64 characters (inclusive).
  late final pulumi.Output<String> displayName;

  /// The relative resource name of this source. See: https://cloud.google.com/apis/design/resource_names#relative_resource_name Example: "organizations/{organization_id}/sources/{source_id}"
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> organizationId;

  /// Creates a new [Source].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Source]. {@macro pulumi_securitycenter_v1_source_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Source(String name, {SourceArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'google-native:securitycenter/v1:Source',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(
          version: '0.32.0',
          replaceOnChanges: ['organizationId'],
        ).merge(options),
      ) {
    canonicalName = registerOutput<String>('canonicalName');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
  }

  /// Creates a typed reference to an existing [Source] resource.
  Source.reference(String urn)
    : super(
        'google-native:securitycenter/v1:Source',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    canonicalName = registerOutput<String>('canonicalName');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
  }
}
