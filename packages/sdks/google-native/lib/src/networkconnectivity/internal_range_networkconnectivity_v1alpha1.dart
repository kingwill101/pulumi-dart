import 'package:pulumi/pulumi.dart' as pulumi;

import 'internal_range_networkconnectivity_v1alpha1_args.dart';

/// Creates a new internal range in a given project and location.
class InternalRangeNetworkconnectivityV1alpha1 extends pulumi.CustomResource {
  /// Time when the internal range was created.
  late final pulumi.Output<String> createTime;

  /// A description of this resource.
  late final pulumi.Output<String> description;

  /// Optional. Resource ID (i.e. 'foo' in '[...]/projects/p/locations/l/internalRanges/foo') See https://google.aip.dev/122#resource-id-segments Unique per location.
  late final pulumi.Output<String?> internalRangeId;

  /// IP range that this internal range defines.
  late final pulumi.Output<String> ipCidrRange;

  /// User-defined labels.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Immutable. The name of an internal range. Format: projects/{project}/locations/{location}/internalRanges/{internal_range} See: https://google.aip.dev/122#fields-representing-resource-names
  late final pulumi.Output<String> name;

  /// The URL or resource ID of the network in which to reserve the internal range. The network cannot be deleted if there are any reserved internal ranges referring to it. Legacy networks are not supported. This can only be specified for a global internal address. Example: - URL: /compute/v1/projects/{project}/global/networks/{resourceId} - ID: network123
  late final pulumi.Output<String> network;

  /// Optional. Types of resources that are allowed to overlap with the current internal range.
  late final pulumi.Output<List<String>> overlaps;

  /// The type of peering set for this internal range.
  late final pulumi.Output<String> peering;

  /// An alternative to ip_cidr_range. Can be set when trying to create a reservation that automatically finds a free range of the given size. If both ip_cidr_range and prefix_length are set, there is an error if the range sizes do not match. Can also be used during updates to change the range size.
  late final pulumi.Output<int> prefixLength;
  late final pulumi.Output<String> project;

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if the original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  late final pulumi.Output<String?> requestId;

  /// Optional. Can be set to narrow down or pick a different address space while searching for a free range. If not set, defaults to the "10.0.0.0/8" address space. This can be used to search in other rfc-1918 address spaces like "172.16.0.0/12" and "192.168.0.0/16" or non-rfc-1918 address spaces used in the VPC.
  late final pulumi.Output<List<String>> targetCidrRange;

  /// Time when the internal range was updated.
  late final pulumi.Output<String> updateTime;

  /// The type of usage set for this internal range.
  late final pulumi.Output<String> usage;

  /// The list of resources that refer to this internal range. Resources that use the internal range for their range allocation are referred to as users of the range. Other resources mark themselves as users while doing so by creating a reference to this internal range. Having a user, based on this reference, prevents deletion of the internal range that is referred to. Can be empty.
  late final pulumi.Output<List<String>> users;

  /// Creates a new [InternalRangeNetworkconnectivityV1alpha1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [InternalRangeNetworkconnectivityV1alpha1]. {@macro pulumi_networkconnectivity_v1alpha1_internal_range_networkconnectivity_v1alpha1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  InternalRangeNetworkconnectivityV1alpha1(
    String name, {
    InternalRangeNetworkconnectivityV1alpha1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:networkconnectivity/v1alpha1:InternalRange',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'project'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    internalRangeId = registerOutput<String?>('internalRangeId');
    ipCidrRange = registerOutput<String>('ipCidrRange');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    network = registerOutput<String>('network');
    overlaps = registerOutput<List<String>>(
      'overlaps',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    peering = registerOutput<String>('peering');
    prefixLength = registerOutput<int>('prefixLength');
    project = registerOutput<String>('project');
    requestId = registerOutput<String?>('requestId');
    targetCidrRange = registerOutput<List<String>>(
      'targetCidrRange',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updateTime = registerOutput<String>('updateTime');
    usage = registerOutput<String>('usage');
    users = registerOutput<List<String>>(
      'users',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [InternalRangeNetworkconnectivityV1alpha1] resource.
  InternalRangeNetworkconnectivityV1alpha1.reference(String urn)
    : super(
        'google-native:networkconnectivity/v1alpha1:InternalRange',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    internalRangeId = registerOutput<String?>('internalRangeId');
    ipCidrRange = registerOutput<String>('ipCidrRange');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    network = registerOutput<String>('network');
    overlaps = registerOutput<List<String>>(
      'overlaps',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    peering = registerOutput<String>('peering');
    prefixLength = registerOutput<int>('prefixLength');
    project = registerOutput<String>('project');
    requestId = registerOutput<String?>('requestId');
    targetCidrRange = registerOutput<List<String>>(
      'targetCidrRange',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updateTime = registerOutput<String>('updateTime');
    usage = registerOutput<String>('usage');
    users = registerOutput<List<String>>(
      'users',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
