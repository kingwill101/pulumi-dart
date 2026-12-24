import 'package:pulumi/pulumi.dart' as pulumi;

import 'data.dart';
import 'resource_args.dart';

class ResourceType extends pulumi.CustomResource {
  late final pulumi.Output<String> private;
  late final pulumi.Output<List<String>> privateArray;
  late final pulumi.Output<Data> privateData;
  late final pulumi.Output<List<Data>> privateDataArray;
  late final pulumi.Output<Map<String, Data>> privateDataMap;
  late final pulumi.Output<Map<String, String>> privateMap;
  late final pulumi.Output<String> public;
  late final pulumi.Output<Data> publicData;

  /// Creates a new [ResourceType].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ResourceType]. {@macro pulumi_index_resource_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ResourceType(
    String name, {
    ResourceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'secret:index:Resource',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '14.0.0').merge(options),
         additionalSecretOutputs: const [
           'private',
           'privateArray',
           'privateData',
           'privateDataArray',
           'privateDataMap',
           'privateMap',
         ],
       ) {
    private = registerOutput<String>('private', isSecret: true);
    privateArray = registerOutput<List<String>>(
      'privateArray',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    privateData = registerOutput<Data>(
      'privateData',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Data.fromMap),
      isSecret: true,
    );
    privateDataArray = registerOutput<List<Data>>(
      'privateDataArray',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, Data.fromMap),
      ),
      isSecret: true,
    );
    privateDataMap = registerOutput<Map<String, Data>>(
      'privateDataMap',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectMap(value, Data.fromMap),
      ),
      isSecret: true,
    );
    privateMap = registerOutput<Map<String, String>>(
      'privateMap',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    public = registerOutput<String>('public');
    publicData = registerOutput<Data>(
      'publicData',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Data.fromMap),
    );
  }

  /// Creates a typed reference to an existing [ResourceType] resource.
  ResourceType.reference(String urn)
    : super(
        'secret:index:Resource',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const [
          'private',
          'privateArray',
          'privateData',
          'privateDataArray',
          'privateDataMap',
          'privateMap',
        ],
        isResourceReference: true,
      ) {
    private = registerOutput<String>('private', isSecret: true);
    privateArray = registerOutput<List<String>>(
      'privateArray',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    privateData = registerOutput<Data>(
      'privateData',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Data.fromMap),
      isSecret: true,
    );
    privateDataArray = registerOutput<List<Data>>(
      'privateDataArray',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, Data.fromMap),
      ),
      isSecret: true,
    );
    privateDataMap = registerOutput<Map<String, Data>>(
      'privateDataMap',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectMap(value, Data.fromMap),
      ),
      isSecret: true,
    );
    privateMap = registerOutput<Map<String, String>>(
      'privateMap',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    public = registerOutput<String>('public');
    publicData = registerOutput<Data>(
      'publicData',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Data.fromMap),
    );
  }
}
