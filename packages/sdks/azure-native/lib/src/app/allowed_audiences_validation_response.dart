// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the Allowed Audiences validation flow.
class const AllowedAudiencesValidationResponse({
  /// The configuration settings of the allowed list of audiences from which to validate the JWT token.
  final pulumi.Input<List<String>?>? allowedAudiences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedAudiences': ?allowedAudiences};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAudiences: pulumi.decodeOptionalInput(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
