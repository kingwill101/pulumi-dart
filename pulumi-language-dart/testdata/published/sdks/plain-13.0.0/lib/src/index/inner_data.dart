// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InnerData({
  required final pulumi.Input<List<bool>> boolArray,
  required final pulumi.Input<bool> boolean,
  required final pulumi.Input<double> float,
  required final pulumi.Input<int> integer,
  required final pulumi.Input<String> string_,
  required final pulumi.Input<Map<String, String>> stringMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolArray': boolArray,
      'boolean': boolean,
      'float': float,
      'integer': integer,
      'string': string_,
      'stringMap': stringMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolArray: pulumi.decodeInput(map['boolArray'], (value) => pulumi.decodeList(value, pulumi.decodeBool)),
      boolean: pulumi.decodeInput(map['boolean'], pulumi.decodeBool),
      float: pulumi.decodeInput(map['float'], pulumi.decodeNumber),
      integer: pulumi.decodeInput(map['integer'], pulumi.decodeInt),
      string_: pulumi.decodeInput(map['string'], pulumi.decodeString),
      stringMap: pulumi.decodeInput(map['stringMap'], (value) => pulumi.decodeMap(value, pulumi.decodeString)),
    );
  }
}
