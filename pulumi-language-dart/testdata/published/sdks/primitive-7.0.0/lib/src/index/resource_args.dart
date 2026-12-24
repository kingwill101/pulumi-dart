// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  required final pulumi.Input<bool> boolean,
  required final pulumi.Input<Map<String, bool>> booleanMap,
  required final pulumi.Input<double> float,
  required final pulumi.Input<int> integer,
  required final pulumi.Input<List<double>> numberArray,
  required final pulumi.Input<String> string_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolean': boolean,
      'booleanMap': booleanMap,
      'float': float,
      'integer': integer,
      'numberArray': numberArray,
      'string': string_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolean: pulumi.decodeInput(map['boolean'], pulumi.decodeBool),
      booleanMap: pulumi.decodeInput(map['booleanMap'], (value) => pulumi.decodeMap(value, pulumi.decodeBool)),
      float: pulumi.decodeInput(map['float'], pulumi.decodeNumber),
      integer: pulumi.decodeInput(map['integer'], pulumi.decodeInt),
      numberArray: pulumi.decodeInput(map['numberArray'], (value) => pulumi.decodeList(value, pulumi.decodeNumber)),
      string_: pulumi.decodeInput(map['string'], pulumi.decodeString),
    );
  }
}
