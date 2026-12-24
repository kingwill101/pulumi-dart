// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by invoke.
class const InvokeResult({
  final bool? boolean,
  final Map<String, bool>? booleanMap,
  final double? float,
  final int? integer,
  final List<double>? numberArray,
  final String? string_,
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
      boolean: pulumi.decodeOptional(map['boolean'], pulumi.decodeBool),
      booleanMap: pulumi.decodeOptional(map['booleanMap'], (value) => pulumi.decodeMap(value, pulumi.decodeBool)),
      float: pulumi.decodeOptional(map['float'], pulumi.decodeNumber),
      integer: pulumi.decodeOptional(map['integer'], pulumi.decodeInt),
      numberArray: pulumi.decodeOptional(map['numberArray'], (value) => pulumi.decodeList(value, pulumi.decodeNumber)),
      string_: pulumi.decodeOptional(map['string'], pulumi.decodeString),
    );
  }
}
