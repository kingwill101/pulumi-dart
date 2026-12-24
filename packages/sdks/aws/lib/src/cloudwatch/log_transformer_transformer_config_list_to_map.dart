// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigListToMap({
  /// Specifies whether the list will be flattened into single items. Defaults to `false`.
  final pulumi.Input<bool?>? flatten,

  /// Required if `flatten` is set to true. Specifies the element to keep. Allowed values are `first` and `last`.
  final pulumi.Input<String?>? flattenedElement,

  /// Specifies the key of the field to be extracted as keys in the generated map.
  required final pulumi.Input<String> key,

  /// Specifies the key in the log event that has a list of objects that will be converted to a map.
  required final pulumi.Input<String> source,

  /// Specifies the key of the field that will hold the generated map.
  final pulumi.Input<String?>? target,

  /// Specifies the values that will be extracted from the source objects and put into the values of the generated map. If omitted, original objects in the source list will be put into the values of the generated map.
  final pulumi.Input<String?>? valueKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flatten': ?flatten,
      'flattenedElement': ?flattenedElement,
      'key': key,
      'source': source,
      'target': ?target,
      'valueKey': ?valueKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flatten: pulumi.decodeOptionalInput(map['flatten'], pulumi.decodeBool),
      flattenedElement: pulumi.decodeOptionalInput(
        map['flattenedElement'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      valueKey: pulumi.decodeOptionalInput(
        map['valueKey'],
        pulumi.decodeString,
      ),
    );
  }
}
