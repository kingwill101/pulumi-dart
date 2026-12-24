// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_web_test_validation_rules_content.dart';

class const StandardWebTestValidationRules({
  /// A `content` block as defined above.
  final pulumi.Input<StandardWebTestValidationRulesContent?>? content,

  /// The expected status code of the response. Default is '200', '0' means 'response code &lt; 400'
  final pulumi.Input<int?>? expectedStatusCode,

  /// The number of days of SSL certificate validity remaining for the checked endpoint. If the certificate has a shorter remaining lifetime left, the test will fail. This number should be between 1 and 365.
  final pulumi.Input<int?>? sslCertRemainingLifetime,

  /// Should the SSL check be enabled?
  final pulumi.Input<bool?>? sslCheckEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content':
          ?pulumi.Input.mapOptionalInputValue<
            StandardWebTestValidationRulesContent,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'expectedStatusCode': ?expectedStatusCode,
      'sslCertRemainingLifetime': ?sslCertRemainingLifetime,
      'sslCheckEnabled': ?sslCheckEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalObjectInput(
        map['content'],
        StandardWebTestValidationRulesContent.fromMap,
      ),
      expectedStatusCode: pulumi.decodeOptionalInput(
        map['expectedStatusCode'],
        pulumi.decodeInt,
      ),
      sslCertRemainingLifetime: pulumi.decodeOptionalInput(
        map['sslCertRemainingLifetime'],
        pulumi.decodeInt,
      ),
      sslCheckEnabled: pulumi.decodeOptionalInput(
        map['sslCheckEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
