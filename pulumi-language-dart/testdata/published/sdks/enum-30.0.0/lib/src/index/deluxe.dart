import 'package:pulumi/pulumi.dart' as pulumi;

import 'deluxe_args.dart';
import 'holder.dart';
import 'int_enum.dart';
import 'number_enum.dart';
import 'string_enum.dart';
import 'wordy_enum.dart';

class Deluxe extends pulumi.CustomResource {
  late final pulumi.Output<List<StringEnum>?> arrayOfEnum;
  late final pulumi.Output<Holder?> holder;
  late final pulumi.Output<Map<String, IntEnum>?> mapOfEnum;
  late final pulumi.Output<NumberEnum?> numberEnum;
  late final pulumi.Output<dynamic> unionEnum;
  late final pulumi.Output<WordyEnum?> wordyEnum;

  /// Creates a new [Deluxe].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Deluxe]. {@macro pulumi_index_deluxe_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Deluxe(String name, {DeluxeArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'enum:index:Deluxe',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(version: '30.0.0').merge(options),
      ) {
    arrayOfEnum = registerOutput<List<StringEnum>?>(
      'arrayOfEnum',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeEnumList(value, StringEnum.fromValue),
      ),
    );
    holder = registerOutput<Holder?>(
      'holder',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Holder.fromMap),
    );
    mapOfEnum = registerOutput<Map<String, IntEnum>?>(
      'mapOfEnum',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeEnumMap(value, IntEnum.fromValue),
      ),
    );
    numberEnum = registerOutput<NumberEnum?>(
      'numberEnum',
      decoder: (raw) => pulumi.decodeEnumOptional(raw, NumberEnum.fromValue),
    );
    unionEnum = registerOutput<dynamic>('unionEnum');
    wordyEnum = registerOutput<WordyEnum?>(
      'wordyEnum',
      decoder: (raw) => pulumi.decodeEnumOptional(raw, WordyEnum.fromValue),
    );
  }

  /// Creates a typed reference to an existing [Deluxe] resource.
  Deluxe.reference(String urn)
    : super(
        'enum:index:Deluxe',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arrayOfEnum = registerOutput<List<StringEnum>?>(
      'arrayOfEnum',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeEnumList(value, StringEnum.fromValue),
      ),
    );
    holder = registerOutput<Holder?>(
      'holder',
      decoder: (raw) => pulumi.decodeNullableObject(raw, Holder.fromMap),
    );
    mapOfEnum = registerOutput<Map<String, IntEnum>?>(
      'mapOfEnum',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeEnumMap(value, IntEnum.fromValue),
      ),
    );
    numberEnum = registerOutput<NumberEnum?>(
      'numberEnum',
      decoder: (raw) => pulumi.decodeEnumOptional(raw, NumberEnum.fromValue),
    );
    unionEnum = registerOutput<dynamic>('unionEnum');
    wordyEnum = registerOutput<WordyEnum?>(
      'wordyEnum',
      decoder: (raw) => pulumi.decodeEnumOptional(raw, WordyEnum.fromValue),
    );
  }
}
