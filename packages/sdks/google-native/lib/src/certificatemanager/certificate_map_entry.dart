import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_map_entry_args.dart';

/// Creates a new CertificateMapEntry in a given project and location.
class CertificateMapEntry extends pulumi.CustomResource {
  /// Required. A user-provided name of the certificate map entry.
  late final pulumi.Output<String> certificateMapEntryId;
  late final pulumi.Output<String> certificateMapId;

  /// A set of Certificates defines for the given `hostname`. There can be defined up to four certificates in each Certificate Map Entry. Each certificate must match pattern `projects/*/locations/*/certificates/*`.
  late final pulumi.Output<List<String>> certificates;

  /// The creation timestamp of a Certificate Map Entry.
  late final pulumi.Output<String> createTime;

  /// One or more paragraphs of text description of a certificate map entry.
  late final pulumi.Output<String> description;

  /// A Hostname (FQDN, e.g. `example.com`) or a wildcard hostname expression (`*.example.com`) for a set of hostnames with common suffix. Used as Server Name Indication (SNI) for selecting a proper certificate.
  late final pulumi.Output<String> hostname;

  /// Set of labels associated with a Certificate Map Entry.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// A predefined matcher for particular cases, other than SNI selection.
  late final pulumi.Output<String> matcher;

  /// A user-defined name of the Certificate Map Entry. Certificate Map Entry names must be unique globally and match pattern `projects/*/locations/*/certificateMaps/*/certificateMapEntries/*`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// A serving state of this Certificate Map Entry.
  late final pulumi.Output<String> state;

  /// The update timestamp of a Certificate Map Entry.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [CertificateMapEntry].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [CertificateMapEntry]. {@macro pulumi_certificatemanager_v1_certificate_map_entry_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  CertificateMapEntry(
    String name, {
    CertificateMapEntryArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:certificatemanager/v1:CertificateMapEntry',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'certificateMapEntryId',
             'certificateMapId',
             'location',
             'project',
           ],
         ).merge(options),
       ) {
    certificateMapEntryId = registerOutput<String>('certificateMapEntryId');
    certificateMapId = registerOutput<String>('certificateMapId');
    certificates = registerOutput<List<String>>(
      'certificates',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    hostname = registerOutput<String>('hostname');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    matcher = registerOutput<String>('matcher');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [CertificateMapEntry] resource.
  CertificateMapEntry.reference(String urn)
    : super(
        'google-native:certificatemanager/v1:CertificateMapEntry',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    certificateMapEntryId = registerOutput<String>('certificateMapEntryId');
    certificateMapId = registerOutput<String>('certificateMapId');
    certificates = registerOutput<List<String>>(
      'certificates',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    hostname = registerOutput<String>('hostname');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    matcher = registerOutput<String>('matcher');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
  }
}
