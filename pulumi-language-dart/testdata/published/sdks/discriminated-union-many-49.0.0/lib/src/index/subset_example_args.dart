import 'package:pulumi/pulumi.dart' as pulumi;

import 'variant1.dart';
import 'variant2.dart';
import 'variant3.dart';

/// {@template pulumi_index_subset_example_args_doc}
/// The set of arguments for SubsetExample.
/// {@endtemplate}
/// {@macro pulumi_index_subset_example_args_doc}
class const SubsetExampleArgs({final pulumi.Input<dynamic>? unionOf}) {
  /// Typed view of [unionOf].
  pulumi.Output<SubsetExampleArgsUnionOfUnion?>? get unionOfValue =>
      switch (unionOf) {
        null => null,
        final input => pulumi.decodeUnionInput<SubsetExampleArgsUnionOfUnion?>(
          input,
          (value) => value == null
              ? null
              : SubsetExampleArgsUnionOfUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'unionOf': ?unionOf};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unionOf: pulumi.decodeOptionalInput(map['unionOf'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'discriminantKind' wire property.
sealed class SubsetExampleArgsUnionOfUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SubsetExampleArgsUnionOfUnion item => item,
    Variant1 item => SubsetExampleArgsUnionOfUnionAsVariant1(item),
    Variant2 item => SubsetExampleArgsUnionOfUnionAsVariant2(item),
    Variant3 item => SubsetExampleArgsUnionOfUnionAsVariant3(item),
    Map map => pulumi.decodeObject(map, SubsetExampleArgsUnionOfUnion.fromMap),
    _ => throw FormatException('Invalid SubsetExampleArgsUnionOfUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['discriminantKind']) {
        'variant1' => SubsetExampleArgsUnionOfUnionAsVariant1(
          Variant1.fromMap(map),
        ),
        'variant2' => SubsetExampleArgsUnionOfUnionAsVariant2(
          Variant2.fromMap(map),
        ),
        'variant3' => SubsetExampleArgsUnionOfUnionAsVariant3(
          Variant3.fromMap(map),
        ),
        _ => throw FormatException(
          'Unknown SubsetExampleArgsUnionOfUnion discriminator',
        ),
      };
}

final class const SubsetExampleArgsUnionOfUnionAsVariant1(final Variant1 value)
    extends SubsetExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant1',
    ...value.toMap(),
  };
}

final class const SubsetExampleArgsUnionOfUnionAsVariant2(final Variant2 value)
    extends SubsetExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant2',
    ...value.toMap(),
  };
}

final class const SubsetExampleArgsUnionOfUnionAsVariant3(final Variant3 value)
    extends SubsetExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant3',
    ...value.toMap(),
  };
}
