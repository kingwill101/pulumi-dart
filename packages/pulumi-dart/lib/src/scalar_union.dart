import 'decode.dart';
import 'input.dart';

/// A text or integer input, for example a named or numbered Kubernetes port.
sealed class StringOrInt {
  const new();
  const factory string(String value) = StringOrIntString;
  const factory integer(int value) = StringOrIntInteger;

  factory fromValue(Object? value) => switch (value) {
    String text => .string(text),
    num number => .integer(decodeInt(number)),
    _ => throw const FormatException('Expected a string or integer.'),
  };

  Object get value;

  /// Wraps the active scalar for use in a resource argument.
  Input<Object> input() => Input.fromValue(value);
}

final class const StringOrIntString(@override final String value)
    extends StringOrInt {}

final class const StringOrIntInteger(@override final int value)
    extends StringOrInt {}

/// A text or boolean input, for example a file name or a default index flag.
sealed class StringOrBool {
  const new();
  const factory string(String value) = StringOrBoolString;
  const factory boolean(bool value) = StringOrBoolBoolean;

  factory fromValue(Object? value) => switch (value) {
    String text => .string(text),
    bool flag => .boolean(flag),
    _ => throw const FormatException('Expected a string or boolean.'),
  };

  Object get value;

  /// Wraps the active scalar for use in a resource argument.
  Input<Object> input() => Input.fromValue(value);
}

final class const StringOrBoolString(@override final String value)
    extends StringOrBool {}

final class const StringOrBoolBoolean(@override final bool value)
    extends StringOrBool {}
