import 'package:pulumi/pulumi.dart';
import 'package:test/test.dart';

enum _Color(@override final String wireValue) implements PulumiEnum<String> {
  red('red'),
  blue('blue');

  static _Color fromValue(String value) => switch (value) {
    'red' => .red,
    'blue' => .blue,
    _ => throw ArgumentError('Unknown Color value: $value'),
  };
}

class _Point {
  const _Point({required this.x, required this.y});

  final int x;
  final int y;

  factory _Point.fromMap(Map<String, dynamic> map) =>
      _Point(x: decodeInt(map['x']), y: decodeInt(map['y']));
}

class _Variant(final String tag) implements Input<Map<String, dynamic>> {
  @override
  Output<Map<String, dynamic>> toOutput() => Output.create({'kind': tag});
}

void main() {
  group('decodeUnionInput', () {
    _Variant decode(dynamic value) => _Variant(value['kind'] as String);

    test('preserves a supplied variant and a decoded secret variant', () async {
      final direct = _Variant('dog');
      expect(
        await decodeUnionInput<_Variant>(direct, decode).getValue(),
        same(direct),
      );
      final secret = Output.createSecret(Output.create({'kind': 'cat'}));
      final data = await decodeUnionInput<_Variant>(secret, decode).getData();
      expect(data.isSecret, isTrue);
      expect(data.value?.tag, 'cat');
    });

    test('skips decoding unknown values and preserves known nulls', () async {
      final unknown = Output.createUnknown<dynamic>();
      final data = await decodeUnionInput<_Variant>(unknown, decode).getData();
      expect(data.isKnown, isFalse);
      final known = await decodeUnionInput<_Variant?>(
        Output.create(null),
        (value) => null,
      ).getData();
      expect(known.isKnown, isTrue);
      expect(known.value, isNull);
    });
  });

  group('decode helpers', () {
    test('decode scalars', () {
      expect(decodeString('a'), 'a');
      expect(decodeBool(true), isTrue);
      expect(decodeInt(3), 3);
      expect(decodeInt(3.0), 3);
      expect(decodeNumber(3), 3.0);
      expect(decodeNumber(3.5), 3.5);
    });

    test('decodeInt rejects non-integral numbers', () {
      expect(() => decodeInt(3.5), throwsFormatException);
      expect(() => decodeInt('nope'), throwsFormatException);
    });

    test('decodeOptional preserves null', () async {
      expect(decodeOptional(null, decodeString), isNull);
      expect(decodeOptional('x', decodeString), 'x');
      expect(decodeNullableObject(null, _Point.fromMap), isNull);
      expect(decodeEnumOptional(null, _Color.fromValue), isNull);
    });

    test('decode objects and nested collections', () {
      final point = decodeObject({'x': 1, 'y': 2.0}, _Point.fromMap);
      expect((point.x, point.y), (1, 2));

      expect(
        decodeObjectList([
          {'x': 1, 'y': 2},
          {'x': 3, 'y': 4},
        ], _Point.fromMap).map((p) => p.x),
        [1, 3],
      );
      expect(
        decodeObjectMap({
          'a': {'x': 1, 'y': 2},
        }, _Point.fromMap)['a']?.y,
        2,
      );
      expect(decodeList([1, 2.0], decodeInt), [1, 2]);
      expect(decodeMap({'a': 'b'}, decodeString), {'a': 'b'});
    });

    test('decode enums via fromValue tear-offs', () {
      expect(decodeEnum('red', _Color.fromValue), _Color.red);
      expect(decodeEnumList(['red', 'blue'], _Color.fromValue), [
        _Color.red,
        _Color.blue,
      ]);
      expect(decodeEnumMap({'c': 'blue'}, _Color.fromValue), {
        'c': _Color.blue,
      });
      expect(() => decodeEnum('green', _Color.fromValue), throwsArgumentError);
    });

    test('decodeInput variants wrap values and preserve nulls', () async {
      expect((await decodeInput(1, decodeInt).toOutput().getData()).value, 1);
      expect(
        (await decodeEnumInput(
          'red',
          _Color.fromValue,
        ).toOutput().getData()).value,
        _Color.red,
      );
      expect(
        (await decodeObjectInput({
          'x': 1,
          'y': 2,
        }, _Point.fromMap).toOutput().getData()).value?.x,
        1,
      );
      expect(decodeOptionalInput(null, decodeString), isNull);
      expect(decodeEnumOptionalInput(null, _Color.fromValue), isNull);
      expect(decodeOptionalObjectInput(null, _Point.fromMap), isNull);
      final optional = decodeOptionalInput('x', decodeString);
      expect((await optional!.toOutput().getData()).value, 'x');
    });
  });
}
