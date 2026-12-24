import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/list_meta.dart';
import 'stateful_set.dart';
import 'stateful_set_list_args.dart';

/// StatefulSetList is a collection of StatefulSets.
class StatefulSetListAppsV1 extends pulumi.CustomResource {
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  late final pulumi.Output<String> apiVersion;

  /// Items is the list of stateful sets.
  late final pulumi.Output<List<StatefulSet>> items;

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  late final pulumi.Output<String> kind;

  /// Standard list's metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
  late final pulumi.Output<ListMeta> metadata;

  /// Creates a new [StatefulSetListAppsV1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [StatefulSetListAppsV1]. {@macro pulumi_apps_v1_stateful_set_list_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  StatefulSetListAppsV1(
    String name, {
    StatefulSetListArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'kubernetes:apps/v1:StatefulSetList',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    apiVersion = registerOutput<String>('apiVersion');
    items = registerOutput<List<StatefulSet>>(
      'items',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, StatefulSet.fromMap),
      ),
    );
    kind = registerOutput<String>('kind');
    metadata = registerOutput<ListMeta>(
      'metadata',
      decoder: (raw) => pulumi.decodeNullableObject(raw, ListMeta.fromMap),
    );
  }

  /// Creates a typed reference to an existing [StatefulSetListAppsV1] resource.
  StatefulSetListAppsV1.reference(String urn)
    : super(
        'kubernetes:apps/v1:StatefulSetList',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    apiVersion = registerOutput<String>('apiVersion');
    items = registerOutput<List<StatefulSet>>(
      'items',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, StatefulSet.fromMap),
      ),
    );
    kind = registerOutput<String>('kind');
    metadata = registerOutput<ListMeta>(
      'metadata',
      decoder: (raw) => pulumi.decodeNullableObject(raw, ListMeta.fromMap),
    );
  }
}
