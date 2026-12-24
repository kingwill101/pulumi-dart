import 'package:pulumi/pulumi.dart';
import 'package:test/test.dart';

void main() {
  test('typed views preserve values and output metadata', () async {
    final source = Output.createSecret(Output.create('http'));
    final result = await source
        .apply<StringOrInt>(StringOrInt.fromValue)
        .getData();
    expect(result.isSecret, isTrue);
    expect(result.value, isA<StringOrIntString>());
    final unknown = await Output.createUnknown<int>()
        .apply<StringOrInt>(StringOrInt.fromValue)
        .getData();
    expect(unknown.isKnown, isFalse);
    final flag = await Output.create(false)
        .apply<StringOrBool>(StringOrBool.fromValue)
        .getValue();
    expect(flag, isA<StringOrBoolBoolean>());
  });

  test('scalar inputs serialize to primitives', () async {
    final Input<dynamic> port = const StringOrInt.integer(443).input();
    expect(await port.toOutput().getValue(), 443);
    expect(
      await const StringOrInt.string('443').input().toOutput().getValue(),
      '443',
    );
    expect(
      await const StringOrBool.boolean(false).input().toOutput().getValue(),
      false,
    );
    expect(
      await const StringOrBool.string('false').input().toOutput().getValue(),
      'false',
    );
  });

  test('wire decoding distinguishes integers, booleans and strings', () {
    String describe(StringOrInt port) => switch (port) {
      StringOrIntInteger() => 'number',
      StringOrIntString() => 'name',
    };
    expect(describe(StringOrInt.fromValue(443.0)), 'number');
    expect(describe(StringOrInt.fromValue('443')), 'name');
    expect(StringOrBool.fromValue(false), isA<StringOrBoolBoolean>());
    expect(StringOrBool.fromValue('false'), isA<StringOrBoolString>());
    for (final value in [null, true, 3.4, {}]) {
      expect(() => StringOrInt.fromValue(value), throwsFormatException);
    }
    expect(() => StringOrBool.fromValue(0), throwsFormatException);
  });
}
