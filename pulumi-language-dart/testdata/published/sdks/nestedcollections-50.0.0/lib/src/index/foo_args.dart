import 'package:pulumi/pulumi.dart' as pulumi;

import 'bar.dart';

/// {@template pulumi_index_foo_args_doc}
/// The set of arguments for Foo.
/// {@endtemplate}
/// {@macro pulumi_index_foo_args_doc}
class const FooArgs({
  final pulumi.Input<List<List<List<Bar>>>?>? conditionSets,
  final pulumi.Input<Map<String, Map<String, Map<String, String>>>?>?
  privateEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<List<List<Bar>>>,
            List<List<List<Map<String, dynamic>>>>
          >(
            conditionSets,
            (value) =>
                pulumi.Input.encodeList<
                  List<List<Bar>>,
                  List<List<Map<String, dynamic>>>
                >(
                  value,
                  (value) =>
                      pulumi.Input.encodeList<
                        List<Bar>,
                        List<Map<String, dynamic>>
                      >(
                        value,
                        (value) =>
                            pulumi.Input.encodeList<Bar, Map<String, dynamic>>(
                              value,
                              (value) => value.toMap(),
                            ),
                      ),
                ),
          ),
      'privateEndpoint': ?privateEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionSets: pulumi.decodeOptionalInput(
        map['conditionSets'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(
            value,
            (value) => pulumi.decodeObjectList(value, Bar.fromMap),
          ),
        ),
      ),
      privateEndpoint: pulumi.decodeOptionalInput(
        map['privateEndpoint'],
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
