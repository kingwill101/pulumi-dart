import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_record_set_dns_v1beta2_args.dart';
import 'rrset_routing_policy_response_dns_v1beta2.dart';

/// Creates a new ResourceRecordSet.
class ResourceRecordSetResource extends pulumi.CustomResource {
  /// For mutating operation requests only. An optional identifier specified by the client. Must be unique for operation resources in the Operations collection.
  late final pulumi.Output<String?> clientOperationId;
  late final pulumi.Output<String> kind;
  late final pulumi.Output<String> managedZone;

  /// For example, www.example.com.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Configures dynamic query responses based on either the geo location of the querying user or a weighted round robin based routing policy. A valid ResourceRecordSet contains only rrdata (for static resolution) or a routing_policy (for dynamic resolution).
  late final pulumi.Output<RRSetRoutingPolicyResponseDnsV1beta2> routingPolicy;

  /// As defined in RFC 1035 (section 5) and RFC 1034 (section 3.6.1) -- see examples.
  late final pulumi.Output<List<String>> rrdatas;

  /// As defined in RFC 4034 (section 3.2).
  late final pulumi.Output<List<String>> signatureRrdatas;

  /// Number of seconds that this ResourceRecordSet can be cached by resolvers.
  late final pulumi.Output<int> ttl;

  /// The identifier of a supported record type. See the list of Supported DNS record types.
  late final pulumi.Output<String> type;

  /// Creates a new [ResourceRecordSetResource].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ResourceRecordSetResource]. {@macro pulumi_dns_v1beta2_resource_record_set_dns_v1beta2_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ResourceRecordSetResource(
    String name, {
    ResourceRecordSetDnsV1beta2Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:dns/v1beta2:ResourceRecordSet',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['managedZone', 'project'],
         ).merge(options),
       ) {
    clientOperationId = registerOutput<String?>('clientOperationId');
    kind = registerOutput<String>('kind');
    managedZone = registerOutput<String>('managedZone');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    routingPolicy = registerOutput<RRSetRoutingPolicyResponseDnsV1beta2>(
      'routingPolicy',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        RRSetRoutingPolicyResponseDnsV1beta2.fromMap,
      ),
    );
    rrdatas = registerOutput<List<String>>(
      'rrdatas',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    signatureRrdatas = registerOutput<List<String>>(
      'signatureRrdatas',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ttl = registerOutput<int>('ttl');
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [ResourceRecordSetResource] resource.
  ResourceRecordSetResource.reference(String urn)
    : super(
        'google-native:dns/v1beta2:ResourceRecordSet',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    clientOperationId = registerOutput<String?>('clientOperationId');
    kind = registerOutput<String>('kind');
    managedZone = registerOutput<String>('managedZone');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    routingPolicy = registerOutput<RRSetRoutingPolicyResponseDnsV1beta2>(
      'routingPolicy',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        RRSetRoutingPolicyResponseDnsV1beta2.fromMap,
      ),
    );
    rrdatas = registerOutput<List<String>>(
      'rrdatas',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    signatureRrdatas = registerOutput<List<String>>(
      'signatureRrdatas',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ttl = registerOutput<int>('ttl');
    type = registerOutput<String>('type');
  }
}
