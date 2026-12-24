import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/list_meta.dart';
import 'lease_coordination_k8s_io_v1beta1.dart';
import 'lease_list_coordination_k8s_io_v1beta1_args.dart';

/// LeaseList is a list of Lease objects.
class LeaseListResource extends pulumi.CustomResource {
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  late final pulumi.Output<String> apiVersion;

  /// Items is a list of schema objects.
  late final pulumi.Output<List<LeaseCoordinationK8sIoV1beta1>> items;

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  late final pulumi.Output<String> kind;

  /// Standard list metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
  late final pulumi.Output<ListMeta> metadata;

  /// Creates a new [LeaseListResource].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [LeaseListResource]. {@macro pulumi_coordination_k8s_io_v1beta1_lease_list_coordination_k8s_io_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  LeaseListResource(
    String name, {
    LeaseListCoordinationK8sIoV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'kubernetes:coordination.k8s.io/v1beta1:LeaseList',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    apiVersion = registerOutput<String>('apiVersion');
    items = registerOutput<List<LeaseCoordinationK8sIoV1beta1>>(
      'items',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          LeaseCoordinationK8sIoV1beta1.fromMap,
        ),
      ),
    );
    kind = registerOutput<String>('kind');
    metadata = registerOutput<ListMeta>(
      'metadata',
      decoder: (raw) => pulumi.decodeNullableObject(raw, ListMeta.fromMap),
    );
  }

  /// Creates a typed reference to an existing [LeaseListResource] resource.
  LeaseListResource.reference(String urn)
    : super(
        'kubernetes:coordination.k8s.io/v1beta1:LeaseList',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    apiVersion = registerOutput<String>('apiVersion');
    items = registerOutput<List<LeaseCoordinationK8sIoV1beta1>>(
      'items',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          LeaseCoordinationK8sIoV1beta1.fromMap,
        ),
      ),
    );
    kind = registerOutput<String>('kind');
    metadata = registerOutput<ListMeta>(
      'metadata',
      decoder: (raw) => pulumi.decodeNullableObject(raw, ListMeta.fromMap),
    );
  }
}
