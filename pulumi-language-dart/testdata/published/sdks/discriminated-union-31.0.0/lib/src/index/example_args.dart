import 'package:pulumi/pulumi.dart' as pulumi;

import 'variant_one.dart';
import 'variant_two.dart';

/// {@template pulumi_index_example_args_doc}
/// The set of arguments for Example.
/// {@endtemplate}
/// {@macro pulumi_index_example_args_doc}
class const ExampleArgs({
  final pulumi.Input<List<dynamic>?>? arrayOfUnionOf,
  final pulumi.Input<dynamic>? unionOf,
}) {
  /// Typed view of [arrayOfUnionOf].
  pulumi.Output<List<ExampleArgsArrayOfUnionOfUnion>?>?
  get arrayOfUnionOfValue =>
      arrayOfUnionOf?.toOutput().apply<List<ExampleArgsArrayOfUnionOfUnion>?>(
        (value) => pulumi.decodeOptional<List<ExampleArgsArrayOfUnionOfUnion>>(
          value,
          (items) => pulumi.decodeList<ExampleArgsArrayOfUnionOfUnion>(
            items,
            ExampleArgsArrayOfUnionOfUnion.fromValue,
          ),
        ),
      );

  /// Typed view of [unionOf].
  pulumi.Output<ExampleArgsUnionOfUnion?>? get unionOfValue =>
      switch (unionOf) {
        null => null,
        final input => pulumi.decodeUnionInput<ExampleArgsUnionOfUnion?>(
          input,
          (value) =>
              value == null ? null : ExampleArgsUnionOfUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayOfUnionOf': ?arrayOfUnionOf,
      'unionOf': ?unionOf,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayOfUnionOf: pulumi.decodeOptionalInput(
        map['arrayOfUnionOf'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      unionOf: pulumi.decodeOptionalInput(map['unionOf'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'discriminantKind' wire property.
sealed class ExampleArgsArrayOfUnionOfUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ExampleArgsArrayOfUnionOfUnion item => item,
    VariantOne item => ExampleArgsArrayOfUnionOfUnionAsVariantOne(item),
    VariantTwo item => ExampleArgsArrayOfUnionOfUnionAsVariantTwo(item),
    Map map => pulumi.decodeObject(map, ExampleArgsArrayOfUnionOfUnion.fromMap),
    _ => throw FormatException('Invalid ExampleArgsArrayOfUnionOfUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['discriminantKind']) {
        'variant1' => ExampleArgsArrayOfUnionOfUnionAsVariantOne(
          VariantOne.fromMap(map),
        ),
        'variant2' => ExampleArgsArrayOfUnionOfUnionAsVariantTwo(
          VariantTwo.fromMap(map),
        ),
        _ => throw FormatException(
          'Unknown ExampleArgsArrayOfUnionOfUnion discriminator',
        ),
      };
}

final class const ExampleArgsArrayOfUnionOfUnionAsVariantOne(
  final VariantOne value,
) extends ExampleArgsArrayOfUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant1',
    ...value.toMap(),
  };
}

final class const ExampleArgsArrayOfUnionOfUnionAsVariantTwo(
  final VariantTwo value,
) extends ExampleArgsArrayOfUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant2',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'discriminantKind' wire property.
sealed class ExampleArgsUnionOfUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ExampleArgsUnionOfUnion item => item,
    VariantOne item => ExampleArgsUnionOfUnionAsVariantOne(item),
    VariantTwo item => ExampleArgsUnionOfUnionAsVariantTwo(item),
    Map map => pulumi.decodeObject(map, ExampleArgsUnionOfUnion.fromMap),
    _ => throw FormatException('Invalid ExampleArgsUnionOfUnion value'),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['discriminantKind']) {
    'variant1' => ExampleArgsUnionOfUnionAsVariantOne(VariantOne.fromMap(map)),
    'variant2' => ExampleArgsUnionOfUnionAsVariantTwo(VariantTwo.fromMap(map)),
    _ => throw FormatException('Unknown ExampleArgsUnionOfUnion discriminator'),
  };
}

final class const ExampleArgsUnionOfUnionAsVariantOne(final VariantOne value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant1',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariantTwo(final VariantTwo value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant2',
    ...value.toMap(),
  };
}
