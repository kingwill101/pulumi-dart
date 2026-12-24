// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The JSON object that contains the properties to validate a domain.
class const DomainValidationPropertiesResponse({
  /// The date time that the token expires
  required final pulumi.Input<String> expirationDate,

  /// Challenge used for DNS TXT record or file based validation
  required final pulumi.Input<String> validationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationDate': expirationDate,
      'validationToken': validationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationDate: pulumi.decodeInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      validationToken: pulumi.decodeInput(
        map['validationToken'],
        pulumi.decodeString,
      ),
    );
  }
}
