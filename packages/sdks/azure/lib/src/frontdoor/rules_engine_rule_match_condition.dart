// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesEngineRuleMatchCondition({
  /// can be set to `true` or `false` to negate the given condition. Defaults to `false`.
  final pulumi.Input<bool?>? negateCondition,

  /// can be set to `Any`, `IPMatch`, `GeoMatch`, `Equal`, `Contains`, `LessThan`, `GreaterThan`, `LessThanOrEqual`, `GreaterThanOrEqual`, `BeginsWith` or `EndsWith`
  required final pulumi.Input<String> operator,

  /// match against a specific key when `variable` is set to `PostArgs` or `RequestHeader`. It cannot be used with `QueryString` and `RequestMethod`.
  final pulumi.Input<String?>? selector,

  /// can be set to one or more values out of `Lowercase`, `RemoveNulls`, `Trim`, `Uppercase`, `UrlDecode` and `UrlEncode`
  final pulumi.Input<List<String>?>? transforms,

  /// (array) can contain one or more strings.
  final pulumi.Input<List<String>?>? values,

  /// can be set to `IsMobile`, `RemoteAddr`, `RequestMethod`, `QueryString`, `PostArgs`, `RequestURI`, `RequestPath`, `RequestFilename`, `RequestFilenameExtension`,`RequestHeader`,`RequestBody` or `RequestScheme`.
  final pulumi.Input<String?>? variable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'negateCondition': ?negateCondition,
      'operator': operator,
      'selector': ?selector,
      'transforms': ?transforms,
      'values': ?values,
      'variable': ?variable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      negateCondition: pulumi.decodeOptionalInput(
        map['negateCondition'],
        pulumi.decodeBool,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      variable: pulumi.decodeOptionalInput(
        map['variable'],
        pulumi.decodeString,
      ),
    );
  }
}
