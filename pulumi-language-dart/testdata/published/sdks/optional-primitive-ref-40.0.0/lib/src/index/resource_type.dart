import 'package:pulumi/pulumi.dart' as pulumi;

import 'data.dart';
import 'resource_args.dart';

class ResourceType extends pulumi.CustomResource {
  late final pulumi.Output<Data> data;
  late final pulumi.Output<List<Data>?> dataList;
  late final pulumi.Output<Data?> optionalData;

  /// Creates a new [ResourceType].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ResourceType]. {@macro pulumi_index_resource_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ResourceType(
    String name, {
    ResourceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'optional-primitive-ref:index:Resource',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '40.0.0').merge(options),
       ) {
    data = registerOutput<Data>(
      'data',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Data.fromMap),
    );
    dataList = registerOutput<List<Data>?>(
      'dataList',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, Data.fromMap),
      ),
    );
    optionalData = registerOutput<Data?>(
      'optionalData',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Data.fromMap),
    );
  }

  /// Creates a typed reference to an existing [ResourceType] resource.
  ResourceType.reference(String urn)
    : super(
        'optional-primitive-ref:index:Resource',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    data = registerOutput<Data>(
      'data',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Data.fromMap),
    );
    dataList = registerOutput<List<Data>?>(
      'dataList',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, Data.fromMap),
      ),
    );
    optionalData = registerOutput<Data?>(
      'optionalData',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Data.fromMap),
    );
  }
}
