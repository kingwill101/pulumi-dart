import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_args.dart';
import 'domain_state.dart';

class Domain extends pulumi.CustomResource {
  /// The nameservers Appwrite serves this domain's zone from. Point the domain's registrar at these to delegate DNS to Appwrite.
  late final pulumi.Output<List<String>> appwriteNameservers;

  /// Whether a domain registered through Appwrite renews automatically.
  late final pulumi.Output<bool> autoRenewal;

  /// The domain creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The domain name, such as example.com. Must be lowercase. Changing this forces a new resource to be created.
  late final pulumi.Output<String> domain;

  /// When a domain registered through Appwrite expires, in ISO 8601 format. Empty for a domain registered elsewhere.
  late final pulumi.Output<String> expiresAt;

  /// Whether Appwrite found the domain delegated to its nameservers when it last checked. Appwrite checks when the domain is added and when its nameservers are updated or verified, and not otherwise, so a change made at the registrar shows here only after appwrite.DomainNameserversVerification or the Console runs a check.
  late final pulumi.Output<bool> nameserversVerified;

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> organizationId;

  /// Who the domain is registered through: appwrite for a domain bought or transferred through Appwrite. Any other value, including an empty one, means it is registered elsewhere.
  late final pulumi.Output<String> registrar;

  /// The domain last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [Domain].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Domain]. {@macro pulumi_index_domain_domain_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Domain(String name, {DomainArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'appwrite:index/domain:Domain',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(
          version: '2.9.0',
          pluginDownloadURL:
              'github://api.github.com/kingwill101/pulumi-appwrite',
        ).merge(options),
      ) {
    appwriteNameservers = registerOutput<List<String>>(
      'appwriteNameservers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    autoRenewal = registerOutput<bool>('autoRenewal');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    expiresAt = registerOutput<String>('expiresAt');
    nameserversVerified = registerOutput<bool>('nameserversVerified');
    organizationId = registerOutput<String>('organizationId');
    registrar = registerOutput<String>('registrar');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [Domain] resource's state with the given [name] and [id].
  static Domain get(
    String name,
    pulumi.Input<String> id, {
    DomainState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Domain._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Domain._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/domain:Domain',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    appwriteNameservers = registerOutput<List<String>>(
      'appwriteNameservers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    autoRenewal = registerOutput<bool>('autoRenewal');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    expiresAt = registerOutput<String>('expiresAt');
    nameserversVerified = registerOutput<bool>('nameserversVerified');
    organizationId = registerOutput<String>('organizationId');
    registrar = registerOutput<String>('registrar');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [Domain] resource.
  Domain.reference(String urn)
    : super(
        'appwrite:index/domain:Domain',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    appwriteNameservers = registerOutput<List<String>>(
      'appwriteNameservers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    autoRenewal = registerOutput<bool>('autoRenewal');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    expiresAt = registerOutput<String>('expiresAt');
    nameserversVerified = registerOutput<bool>('nameserversVerified');
    organizationId = registerOutput<String>('organizationId');
    registrar = registerOutput<String>('registrar');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
