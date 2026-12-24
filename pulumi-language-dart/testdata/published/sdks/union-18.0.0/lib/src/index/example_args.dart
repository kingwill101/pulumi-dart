import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_example_args_doc}
/// The set of arguments for Example.
/// {@endtemplate}
/// {@macro pulumi_index_example_args_doc}
class const ExampleArgs({
  final pulumi.Input<Map<String, Map<String, dynamic>>?>? mapMapUnionProperty,
  final pulumi.Input<List<dynamic>?>? stringEnumUnionListProperty,
  final pulumi.Input<dynamic>? stringOrIntegerProperty,
  final pulumi.Input<dynamic>? typedEnumProperty,
}) {
  /// Typed view of [mapMapUnionProperty].
  pulumi.Output<Map<String, Map<String, pulumi.Union<String, List<String>>>>?>?
  get mapMapUnionPropertyValue => mapMapUnionProperty
      ?.toOutput()
      .apply<Map<String, Map<String, pulumi.Union<String, List<String>>>>?>(
        (value) =>
            pulumi.decodeOptional<
              Map<String, Map<String, pulumi.Union<String, List<String>>>>
            >(
              value,
              (items) => pulumi
                  .decodeMap<Map<String, pulumi.Union<String, List<String>>>>(
                    items,
                    (items) =>
                        pulumi.decodeMap<pulumi.Union<String, List<String>>>(
                          items,
                          (entry) => switch (entry) {
                            String item =>
                              pulumi.Union<String, List<String>>.fromT0(item),
                            List item =>
                              pulumi.Union<String, List<String>>.fromT1(
                                pulumi.decodeList(item, pulumi.decodeString),
                              ),
                            _ => throw FormatException(
                              'Invalid value for mapMapUnionProperty',
                            ),
                          },
                        ),
                  ),
            ),
      );

  /// Typed view of [stringOrIntegerProperty].
  pulumi.Output<pulumi.StringOrInt?>? get stringOrIntegerPropertyValue =>
      stringOrIntegerProperty?.toOutput().apply<pulumi.StringOrInt?>(
        (value) => value == null ? null : pulumi.StringOrInt.fromValue(value),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mapMapUnionProperty': ?mapMapUnionProperty,
      'stringEnumUnionListProperty': ?stringEnumUnionListProperty,
      'stringOrIntegerProperty': ?stringOrIntegerProperty,
      'typedEnumProperty': ?typedEnumProperty,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mapMapUnionProperty: pulumi.decodeOptionalInput(
        map['mapMapUnionProperty'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeMap(value, (value) => value),
        ),
      ),
      stringEnumUnionListProperty: pulumi.decodeOptionalInput(
        map['stringEnumUnionListProperty'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      stringOrIntegerProperty: pulumi.decodeOptionalInput(
        map['stringOrIntegerProperty'],
        (value) => value,
      ),
      typedEnumProperty: pulumi.decodeOptionalInput(
        map['typedEnumProperty'],
        (value) => value,
      ),
    );
  }
}
