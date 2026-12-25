import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart';
import 'package:pulumi/src/constants.dart';
import 'package:pulumi/src/output.dart';
import 'package:pulumi/src/serializer.dart';
import 'package:pulumi/src/struct_converter.dart';
import 'package:pulumi/src/unknown_values.dart';
import 'package:test/test.dart';

void main() {
  test('both serializers preserve typed unknowns during preview', () async {
    final serializer = Serializer();
    for (final (output, expected) in [
      (Output.createUnknown<bool>(), Constants.unknownBoolValue),
      (Output.createUnknown<int>(), Constants.unknownNumberValue),
      (Output.createUnknown<double>(), Constants.unknownNumberValue),
      (Output.createUnknown<num>(), Constants.unknownNumberValue),
      (Output.createUnknown<List<int>>(), Constants.unknownArrayValue),
      (Output.createUnknown<Set<String>>(), Constants.unknownArrayValue),
      (Output.createUnknown<Map<String, int>>(), Constants.unknownObjectValue),
      (Output.createUnknown<String>(), Constants.unknownValue),
      (Output.createUnknown<int?>(), Constants.unknownValue),
    ]) {
      expect(
        await serializer.serializeAsync('preview', output, false),
        expected,
      );
      expect((await StructConverter.toValue(output)).stringValue, expected);
    }
  });

  test(
    'unknown detection skips signature metadata and checks nested payloads',
    () {
      final fields = Struct()
        ..fields[Constants.specialSigKey] = Value(
          stringValue: Constants.unknownValue,
        )
        ..fields['payload'] = Value(boolValue: false);
      final list = ListValue(
        values: [
          Value(),
          Value(structValue: fields),
        ],
      );
      final wire = Value(listValue: list);
      expect(containsUnknownWireValue(wire), isFalse);
      fields.fields['payload'] = Value(stringValue: Constants.unknownBoolValue);
      expect(containsUnknownWireValue(wire), isTrue);
    },
  );
}
