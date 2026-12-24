import 'package:pulumi/pulumi.dart' as pulumi;

import 'variant1.dart';
import 'variant10.dart';
import 'variant2.dart';
import 'variant3.dart';
import 'variant4.dart';
import 'variant5.dart';
import 'variant6.dart';
import 'variant7.dart';
import 'variant8.dart';
import 'variant9.dart';

/// {@template pulumi_index_example_args_doc}
/// The set of arguments for Example.
/// {@endtemplate}
/// {@macro pulumi_index_example_args_doc}
class const ExampleArgs({final pulumi.Input<dynamic>? unionOf}) {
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
    return <String, dynamic>{'unionOf': ?unionOf};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unionOf: pulumi.decodeOptionalInput(map['unionOf'], (value) => value),
    );
  }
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
    Variant1 item => ExampleArgsUnionOfUnionAsVariant1(item),
    Variant10 item => ExampleArgsUnionOfUnionAsVariant10(item),
    Variant2 item => ExampleArgsUnionOfUnionAsVariant2(item),
    Variant3 item => ExampleArgsUnionOfUnionAsVariant3(item),
    Variant4 item => ExampleArgsUnionOfUnionAsVariant4(item),
    Variant5 item => ExampleArgsUnionOfUnionAsVariant5(item),
    Variant6 item => ExampleArgsUnionOfUnionAsVariant6(item),
    Variant7 item => ExampleArgsUnionOfUnionAsVariant7(item),
    Variant8 item => ExampleArgsUnionOfUnionAsVariant8(item),
    Variant9 item => ExampleArgsUnionOfUnionAsVariant9(item),
    Map map => pulumi.decodeObject(map, ExampleArgsUnionOfUnion.fromMap),
    _ => throw FormatException('Invalid ExampleArgsUnionOfUnion value'),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['discriminantKind']) {
    'variant1' => ExampleArgsUnionOfUnionAsVariant1(Variant1.fromMap(map)),
    'variant10' => ExampleArgsUnionOfUnionAsVariant10(Variant10.fromMap(map)),
    'variant2' => ExampleArgsUnionOfUnionAsVariant2(Variant2.fromMap(map)),
    'variant3' => ExampleArgsUnionOfUnionAsVariant3(Variant3.fromMap(map)),
    'variant4' => ExampleArgsUnionOfUnionAsVariant4(Variant4.fromMap(map)),
    'variant5' => ExampleArgsUnionOfUnionAsVariant5(Variant5.fromMap(map)),
    'variant6' => ExampleArgsUnionOfUnionAsVariant6(Variant6.fromMap(map)),
    'variant7' => ExampleArgsUnionOfUnionAsVariant7(Variant7.fromMap(map)),
    'variant8' => ExampleArgsUnionOfUnionAsVariant8(Variant8.fromMap(map)),
    'variant9' => ExampleArgsUnionOfUnionAsVariant9(Variant9.fromMap(map)),
    _ => throw FormatException('Unknown ExampleArgsUnionOfUnion discriminator'),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant1(final Variant1 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant1',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant10(final Variant10 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant10',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant2(final Variant2 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant2',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant3(final Variant3 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant3',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant4(final Variant4 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant4',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant5(final Variant5 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant5',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant6(final Variant6 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant6',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant7(final Variant7 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant7',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant8(final Variant8 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant8',
    ...value.toMap(),
  };
}

final class const ExampleArgsUnionOfUnionAsVariant9(final Variant9 value)
    extends ExampleArgsUnionOfUnion {
  @override
  Map<String, dynamic> toMap() => {
    'discriminantKind': 'variant9',
    ...value.toMap(),
  };
}
