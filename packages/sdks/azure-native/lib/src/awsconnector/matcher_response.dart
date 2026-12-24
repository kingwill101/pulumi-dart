// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Matcher
class const MatcherResponse({
  /// You can specify values between 0 and 99. You can specify multiple values, or a range of values. The default value is 12.
  final pulumi.Input<String?>? grpcCode,

  /// For Application Load Balancers, you can specify values between 200 and 499, and the default value is 200. You can specify multiple values or a range of values.
  final pulumi.Input<String?>? httpCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'grpcCode': ?grpcCode, 'httpCode': ?httpCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpcCode: pulumi.decodeOptionalInput(
        map['grpcCode'],
        pulumi.decodeString,
      ),
      httpCode: pulumi.decodeOptionalInput(
        map['httpCode'],
        pulumi.decodeString,
      ),
    );
  }
}
