import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_nameservers_args.dart';
import 'domain_nameservers_state.dart';

class DomainNameservers extends pulumi.CustomResource {
  /// The ID of a domain registered through Appwrite. Changing this forces a new resource to be created.
  late final pulumi.Output<String> domainId;

  /// The nameservers to delegate the domain to, at most 13. Omit to delegate it to Appwrite's nameservers, which is what lets Appwrite serve its DNS records. Appwrite does not report the nameservers it last set, so a change made outside Terraform is not detected.
  late final pulumi.Output<List<String>?> nameservers;

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> organizationId;

  /// Creates a new [DomainNameservers].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DomainNameservers]. {@macro pulumi_index_domain_nameservers_domain_nameservers_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DomainNameservers(
    String name, {
    DomainNameserversArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/domainNameservers:DomainNameservers',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    domainId = registerOutput<String>('domainId');
    nameservers = registerOutput<List<String>?>(
      'nameservers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    organizationId = registerOutput<String>('organizationId');
  }

  /// Gets an existing [DomainNameservers] resource's state with the given [name] and [id].
  static DomainNameservers get(
    String name,
    pulumi.Input<String> id, {
    DomainNameserversState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DomainNameservers._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DomainNameservers._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/domainNameservers:DomainNameservers',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    domainId = registerOutput<String>('domainId');
    nameservers = registerOutput<List<String>?>(
      'nameservers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    organizationId = registerOutput<String>('organizationId');
  }

  /// Creates a typed reference to an existing [DomainNameservers] resource.
  DomainNameservers.reference(String urn)
    : super(
        'appwrite:index/domainNameservers:DomainNameservers',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    domainId = registerOutput<String>('domainId');
    nameservers = registerOutput<List<String>?>(
      'nameservers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    organizationId = registerOutput<String>('organizationId');
  }
}
