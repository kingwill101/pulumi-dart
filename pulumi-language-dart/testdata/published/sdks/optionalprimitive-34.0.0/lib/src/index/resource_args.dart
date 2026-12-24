// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  final pulumi.Input<bool?>? boolean,
  final pulumi.Input<Map<String, bool>?>? booleanMap,
  final pulumi.Input<double?>? float,
  final pulumi.Input<int?>? integer,
  final pulumi.Input<List<double>?>? numberArray,
  final pulumi.Input<String?>? string_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolean': ?boolean,
      'booleanMap': ?booleanMap,
      'float': ?float,
      'integer': ?integer,
      'numberArray': ?numberArray,
      'string': ?string_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolean: pulumi.decodeOptionalInput(map['boolean'], pulumi.decodeBool),
      booleanMap: pulumi.decodeOptionalInput(map['booleanMap'], (value) => pulumi.decodeMap(value, pulumi.decodeBool)),
      float: pulumi.decodeOptionalInput(map['float'], pulumi.decodeNumber),
      integer: pulumi.decodeOptionalInput(map['integer'], pulumi.decodeInt),
      numberArray: pulumi.decodeOptionalInput(map['numberArray'], (value) => pulumi.decodeList(value, pulumi.decodeNumber)),
      string_: pulumi.decodeOptionalInput(map['string'], pulumi.decodeString),
    );
  }
}
