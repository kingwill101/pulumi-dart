import 'input.dart';
import 'output.dart';

/// Strongly typed decoders for Pulumi wire payloads.
///
/// Generated provider SDKs use these helpers from `fromMap` factories,
/// resource output decoders, and configuration parsing so that generated code
/// stays free of inline casts, closures, and immediately invoked functions.
/// Every helper accepts the `dynamic` value produced by wire deserialization
/// and either returns the decoded plain value or throws the same cast /
/// validation errors the previous inline expressions raised.

/// Decodes a wire string.
String decodeString(dynamic value) => value as String;

/// Decodes a wire boolean.
bool decodeBool(dynamic value) => value as bool;

/// Decodes a wire number into an integer, rejecting non-integral values.
int decodeInt(dynamic value) => switch (value) {
  int value => value,
  final num value when value == value.toInt() => value.toInt(),
  _ => throw FormatException('Expected an integer, got $value.'),
};

/// Decodes a wire number into a double.
double decodeNumber(dynamic value) => (value as num).toDouble();

/// Decodes an enum wire value using the enum's `fromValue` tear-off.
T decodeEnum<T, W>(dynamic value, T Function(W value) fromValue) =>
    fromValue(value as W);

/// Decodes a nullable enum wire value, preserving `null`.
T? decodeEnumOptional<T, W>(dynamic value, T Function(W value) fromValue) =>
    value == null ? null : fromValue(value as W);

/// Decodes an object wire value using the object's `fromMap` tear-off.
T decodeObject<T>(
  dynamic value,
  T Function(Map<String, dynamic> map) fromMap,
) => fromMap((value as Map).cast<String, dynamic>());

/// Decodes a nullable object wire value, preserving `null`.
T? decodeNullableObject<T>(
  dynamic value,
  T Function(Map<String, dynamic> map) fromMap,
) => value == null ? null : fromMap((value as Map).cast<String, dynamic>());

/// Decodes a list wire value element by element.
List<T> decodeList<T>(dynamic value, T Function(dynamic value) decode) =>
    (value as List).map(decode).toList(growable: false);

/// Decodes a list of object wire values using `fromMap` tear-offs.
List<T> decodeObjectList<T>(
  dynamic value,
  T Function(Map<String, dynamic> map) fromMap,
) => decodeList(value, (item) => decodeObject(item, fromMap));

/// Decodes a list of enum wire values using `fromValue` tear-offs.
List<T> decodeEnumList<T, W>(dynamic value, T Function(W value) fromValue) =>
    decodeList(value, (item) => fromValue(item as W));

/// Decodes a string-keyed map wire value value by value.
Map<String, T> decodeMap<T>(dynamic value, T Function(dynamic value) decode) =>
    (value as Map).cast<String, dynamic>().map(
      (key, item) => MapEntry(key, decode(item)),
    );

/// Decodes a map of object wire values using `fromMap` tear-offs.
Map<String, T> decodeObjectMap<T>(
  dynamic value,
  T Function(Map<String, dynamic> map) fromMap,
) => decodeMap(value, (item) => decodeObject(item, fromMap));

/// Decodes a map of enum wire values using `fromValue` tear-offs.
Map<String, T> decodeEnumMap<T, W>(
  dynamic value,
  T Function(W value) fromValue,
) => decodeMap(value, (item) => fromValue(item as W));

/// Decodes a nullable wire value, preserving `null`.
T? decodeOptional<T>(dynamic value, T Function(dynamic value) decode) =>
    value == null ? null : decode(value);

/// Decodes a wire value and wraps it as an [Input].
Input<T> decodeInput<T>(dynamic value, T Function(dynamic value) decode) =>
    Input.fromValue(decode(value));

/// Decodes a nullable wire value as an optional [Input], preserving `null`.
Input<T>? decodeOptionalInput<T>(
  dynamic value,
  T Function(dynamic value) decode,
) => value == null ? null : Input.fromValue(decode(value));

/// Decodes an enum wire value as an [Input] using a `fromValue` tear-off.
Input<T> decodeEnumInput<T, W>(dynamic value, T Function(W value) fromValue) =>
    Input.fromValue(fromValue(value as W));

/// Decodes a nullable enum wire value as an optional [Input].
Input<T>? decodeEnumOptionalInput<T, W>(
  dynamic value,
  T Function(W value) fromValue,
) => value == null ? null : Input<T>.fromValue(fromValue(value as W));

/// Decodes an object wire value as an [Input] using a `fromMap` tear-off.
Input<T> decodeObjectInput<T>(
  dynamic value,
  T Function(Map<String, dynamic> map) fromMap,
) => Input.fromValue(decodeObject(value, fromMap));

/// Decodes a nullable object wire value as an optional [Input].
Input<T>? decodeOptionalObjectInput<T>(
  dynamic value,
  T Function(Map<String, dynamic> map) fromMap,
) => value == null ? null : decodeObjectInput(value, fromMap);

/// Decodes a sealed variant without flattening its [Input] back into a map.
///
/// Unlike [Output.apply], this retains the decoded object itself. A companion
/// supplied directly already carries the typed fields, including nested inputs.
Output<T> decodeUnionInput<T>(
  Input<dynamic> input,
  T Function(dynamic) decode,
) {
  if (input is T) return Output.create<T>(input as T);
  return Output<T>(
    input.toOutput().getData().then(
      (data) => OutputData<T>(
        value: data.isKnown ? decode(data.value) : null,
        isKnown: data.isKnown,
        isSecret: data.isSecret,
        resources: data.resources,
      ),
    ),
  );
}
