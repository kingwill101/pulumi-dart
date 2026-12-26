import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_record_args.dart';
import 'domain_record_state.dart';

class DomainRecord extends pulumi.CustomResource {
  /// A comment explaining what the record is for.
  late final pulumi.Output<String?> comment;

  /// The record creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The name of the domain whose zone holds the record.
  late final pulumi.Output<String> domain;

  /// The ID of the domain whose zone holds the record. Changing this forces a new resource to be created.
  late final pulumi.Output<String> domainId;

  /// Whether Appwrite manages the record. Locked records cannot be changed or deleted, so they cannot be managed by Terraform; a record this resource creates is never locked.
  late final pulumi.Output<bool> locked;

  /// The record name relative to the domain, such as www, or @ for the domain itself. A full name ending in the domain is also accepted. For SRV records, the service and protocol, such as _sip._tcp.
  late final pulumi.Output<String> name;

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> organizationId;

  /// The port the SRV target serves on, from 0 to 65535. Required for SRV records and not accepted for other types.
  late final pulumi.Output<int?> port;

  /// The record priority, from 0 to 65535. Lower values are tried first. Required for MX and SRV records and not accepted for other types.
  late final pulumi.Output<int?> priority;

  /// Time to live, in seconds. Defaults to 3600.
  late final pulumi.Output<int> ttl;

  /// The record type: A, AAAA, ALIAS, CAA, CNAME, HTTPS, MX, NS, SRV, TXT. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The record last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The record value: an IPv4 address for A, an IPv6 address for AAAA, a host name for ALIAS, CNAME, MX, NS and SRV, a CAA value such as 0 issue "letsencrypt.org", or the text of a TXT record. TXT values may be up to 16384 characters, others up to 255.
  late final pulumi.Output<String> value;

  /// The weight used to share load between SRV targets of equal priority, from 0 to 65535. Required for SRV records and not accepted for other types.
  late final pulumi.Output<int?> weight;

  /// Creates a new [DomainRecord].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DomainRecord]. {@macro pulumi_index_domain_record_domain_record_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DomainRecord(
    String name, {
    DomainRecordArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/domainRecord:DomainRecord',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    comment = registerOutput<String?>('comment');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    domainId = registerOutput<String>('domainId');
    locked = registerOutput<bool>('locked');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    port = registerOutput<int?>('port');
    priority = registerOutput<int?>('priority');
    ttl = registerOutput<int>('ttl');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    value = registerOutput<String>('value');
    weight = registerOutput<int?>('weight');
  }

  /// Gets an existing [DomainRecord] resource's state with the given [name] and [id].
  static DomainRecord get(
    String name,
    pulumi.Input<String> id, {
    DomainRecordState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DomainRecord._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DomainRecord._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/domainRecord:DomainRecord',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    comment = registerOutput<String?>('comment');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    domainId = registerOutput<String>('domainId');
    locked = registerOutput<bool>('locked');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    port = registerOutput<int?>('port');
    priority = registerOutput<int?>('priority');
    ttl = registerOutput<int>('ttl');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    value = registerOutput<String>('value');
    weight = registerOutput<int?>('weight');
  }

  /// Creates a typed reference to an existing [DomainRecord] resource.
  DomainRecord.reference(String urn)
    : super(
        'appwrite:index/domainRecord:DomainRecord',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    comment = registerOutput<String?>('comment');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    domainId = registerOutput<String>('domainId');
    locked = registerOutput<bool>('locked');
    name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    port = registerOutput<int?>('port');
    priority = registerOutput<int?>('priority');
    ttl = registerOutput<int>('ttl');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    value = registerOutput<String>('value');
    weight = registerOutput<int?>('weight');
  }
}
