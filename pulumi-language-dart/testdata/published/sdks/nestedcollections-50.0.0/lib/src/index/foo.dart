import 'package:pulumi/pulumi.dart' as pulumi;

import 'bar.dart';
import 'foo_args.dart';

class Foo extends pulumi.CustomResource {
  late final pulumi.Output<List<List<List<Bar>>>> conditionSets;
  late final pulumi.Output<Map<String, Map<String, Map<String, String>>>>
  privateEndpoint;

  /// Creates a new [Foo].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Foo]. {@macro pulumi_index_foo_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Foo(String name, {FooArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'nestedcollections:index:Foo',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(version: '50.0.0').merge(options),
      ) {
    conditionSets = registerOutput<List<List<List<Bar>>>>(
      'conditionSets',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(
            value,
            (value) => pulumi.decodeObjectList(value, Bar.fromMap),
          ),
        ),
      ),
    );
    privateEndpoint =
        registerOutput<Map<String, Map<String, Map<String, String>>>>(
          'privateEndpoint',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeMap(
              value,
              (value) => pulumi.decodeMap(
                value,
                (value) => pulumi.decodeMap(value, pulumi.decodeString),
              ),
            ),
          ),
        );
  }

  /// Creates a typed reference to an existing [Foo] resource.
  Foo.reference(String urn)
    : super(
        'nestedcollections:index:Foo',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    conditionSets = registerOutput<List<List<List<Bar>>>>(
      'conditionSets',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(
            value,
            (value) => pulumi.decodeObjectList(value, Bar.fromMap),
          ),
        ),
      ),
    );
    privateEndpoint =
        registerOutput<Map<String, Map<String, Map<String, String>>>>(
          'privateEndpoint',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeMap(
              value,
              (value) => pulumi.decodeMap(
                value,
                (value) => pulumi.decodeMap(value, pulumi.decodeString),
              ),
            ),
          ),
        );
  }
}
