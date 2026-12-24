import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/list_meta.dart';
import 'priority_class_list_scheduling_k8s_io_v1alpha1_args.dart';
import 'priority_class_scheduling_k8s_io_v1alpha1.dart';

/// PriorityClassList is a collection of priority classes.
class PriorityClassListResource extends pulumi.CustomResource {
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  late final pulumi.Output<String> apiVersion;

  /// items is the list of PriorityClasses
  late final pulumi.Output<List<PriorityClassSchedulingK8sIoV1alpha1>> items;

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  late final pulumi.Output<String> kind;

  /// Standard list metadata More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
  late final pulumi.Output<ListMeta> metadata;

  /// Creates a new [PriorityClassListResource].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PriorityClassListResource]. {@macro pulumi_scheduling_k8s_io_v1alpha1_priority_class_list_scheduling_k8s_io_v1alpha1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PriorityClassListResource(
    String name, {
    PriorityClassListSchedulingK8sIoV1alpha1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'kubernetes:scheduling.k8s.io/v1alpha1:PriorityClassList',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    apiVersion = registerOutput<String>('apiVersion');
    items = registerOutput<List<PriorityClassSchedulingK8sIoV1alpha1>>(
      'items',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          PriorityClassSchedulingK8sIoV1alpha1.fromMap,
        ),
      ),
    );
    kind = registerOutput<String>('kind');
    metadata = registerOutput<ListMeta>(
      'metadata',
      decoder: (raw) => pulumi.decodeNullableObject(raw, ListMeta.fromMap),
    );
  }

  /// Creates a typed reference to an existing [PriorityClassListResource] resource.
  PriorityClassListResource.reference(String urn)
    : super(
        'kubernetes:scheduling.k8s.io/v1alpha1:PriorityClassList',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    apiVersion = registerOutput<String>('apiVersion');
    items = registerOutput<List<PriorityClassSchedulingK8sIoV1alpha1>>(
      'items',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          PriorityClassSchedulingK8sIoV1alpha1.fromMap,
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
