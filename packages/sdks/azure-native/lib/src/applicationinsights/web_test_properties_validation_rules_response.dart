// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_test_properties_validation_rules_content_validation_response.dart';

/// The collection of validation rule properties
class const WebTestPropertiesValidationRulesResponse({
  /// The collection of content validation properties
  final pulumi.Input<
    WebTestPropertiesValidationRulesContentValidationResponse?
  >?
  contentValidation,

  /// Validate that the WebTest returns the http status code provided.
  final pulumi.Input<int?>? expectedHttpStatusCode,

  /// When set, validation will ignore the status code.
  final pulumi.Input<bool?>? ignoreHttpStatusCode,

  /// A number of days to check still remain before the the existing SSL cert expires.  Value must be positive and the SSLCheck must be set to true.
  final pulumi.Input<int?>? sSLCertRemainingLifetimeCheck,

  /// Checks to see if the SSL cert is still valid.
  final pulumi.Input<bool?>? sSLCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentValidation':
          ?pulumi.Input.mapOptionalInputValue<
            WebTestPropertiesValidationRulesContentValidationResponse,
            Map<String, dynamic>
          >(contentValidation, (value) => value.toMap()),
      'expectedHttpStatusCode': ?expectedHttpStatusCode,
      'ignoreHttpStatusCode': ?ignoreHttpStatusCode,
      'sSLCertRemainingLifetimeCheck': ?sSLCertRemainingLifetimeCheck,
      'sSLCheck': ?sSLCheck,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentValidation: pulumi.decodeOptionalObjectInput(
        map['contentValidation'],
        WebTestPropertiesValidationRulesContentValidationResponse.fromMap,
      ),
      expectedHttpStatusCode: pulumi.decodeOptionalInput(
        map['expectedHttpStatusCode'],
        pulumi.decodeInt,
      ),
      ignoreHttpStatusCode: pulumi.decodeOptionalInput(
        map['ignoreHttpStatusCode'],
        pulumi.decodeBool,
      ),
      sSLCertRemainingLifetimeCheck: pulumi.decodeOptionalInput(
        map['sSLCertRemainingLifetimeCheck'],
        pulumi.decodeInt,
      ),
      sSLCheck: pulumi.decodeOptionalInput(map['sSLCheck'], pulumi.decodeBool),
    );
  }
}
