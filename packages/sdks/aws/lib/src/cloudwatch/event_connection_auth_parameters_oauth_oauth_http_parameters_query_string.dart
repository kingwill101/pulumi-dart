// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventConnectionAuthParametersOauthOauthHttpParametersQueryString({
  /// Specified whether the value is secret.
  final pulumi.Input<bool?>? isValueSecret,

  /// The key for the parameter.
  final pulumi.Input<String?>? key,

  /// The value associated with the key. Created and stored in AWS Secrets Manager if is secret.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isValueSecret': ?isValueSecret,
      'key': ?key,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isValueSecret: pulumi.decodeOptionalInput(
        map['isValueSecret'],
        pulumi.decodeBool,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
