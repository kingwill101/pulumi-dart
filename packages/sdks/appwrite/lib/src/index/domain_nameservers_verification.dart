import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_nameservers_verification_args.dart';
import 'domain_nameservers_verification_state.dart';
import 'domain_nameservers_verification_timeouts.dart';

class DomainNameserversVerification extends pulumi.CustomResource {
  /// The ID of the domain to verify. Changing this forces a new resource to be created.
  late final pulumi.Output<String> domainId;

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> organizationId;
  late final pulumi.Output<DomainNameserversVerificationTimeouts?> timeouts;

  /// Creates a new [DomainNameserversVerification].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DomainNameserversVerification]. {@macro pulumi_index_domain_nameservers_verification_domain_nameservers_verification_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DomainNameserversVerification(
    String name, {
    DomainNameserversVerificationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/domainNameserversVerification:DomainNameserversVerification',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    domainId = registerOutput<String>('domainId');
    organizationId = registerOutput<String>('organizationId');
    timeouts = registerOutput<DomainNameserversVerificationTimeouts?>(
      'timeouts',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        DomainNameserversVerificationTimeouts.fromMap,
      ),
    );
  }

  /// Gets an existing [DomainNameserversVerification] resource's state with the given [name] and [id].
  static DomainNameserversVerification get(
    String name,
    pulumi.Input<String> id, {
    DomainNameserversVerificationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DomainNameserversVerification._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DomainNameserversVerification._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/domainNameserversVerification:DomainNameserversVerification',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    domainId = registerOutput<String>('domainId');
    organizationId = registerOutput<String>('organizationId');
    timeouts = registerOutput<DomainNameserversVerificationTimeouts?>(
      'timeouts',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        DomainNameserversVerificationTimeouts.fromMap,
      ),
    );
  }

  /// Creates a typed reference to an existing [DomainNameserversVerification] resource.
  DomainNameserversVerification.reference(String urn)
    : super(
        'appwrite:index/domainNameserversVerification:DomainNameserversVerification',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    domainId = registerOutput<String>('domainId');
    organizationId = registerOutput<String>('organizationId');
    timeouts = registerOutput<DomainNameserversVerificationTimeouts?>(
      'timeouts',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        DomainNameserversVerificationTimeouts.fromMap,
      ),
    );
  }
}
