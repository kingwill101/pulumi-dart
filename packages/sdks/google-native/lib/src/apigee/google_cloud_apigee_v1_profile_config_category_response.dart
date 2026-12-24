// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Advanced API Security provides security profile that scores the following categories.
class const GoogleCloudApigeeV1ProfileConfigCategoryResponse({
  /// Checks for abuse, which includes any requests sent to the API for purposes other than what it is intended for, such as high volumes of requests, data scraping, and abuse related to authorization.
  required final pulumi.Input<Map<String, dynamic>> abuse,

  /// Checks to see if you have an authorization policy in place.
  required final pulumi.Input<Map<String, dynamic>> authorization,

  /// Checks to see if you have CORS policy in place.
  required final pulumi.Input<Map<String, dynamic>> cors,

  /// Checks to see if you have a mediation policy in place.
  required final pulumi.Input<Map<String, dynamic>> mediation,

  /// Checks to see if you have configured mTLS for the target server.
  required final pulumi.Input<Map<String, dynamic>> mtls,

  /// Checks to see if you have a threat protection policy in place.
  required final pulumi.Input<Map<String, dynamic>> threat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abuse': abuse,
      'authorization': authorization,
      'cors': cors,
      'mediation': mediation,
      'mtls': mtls,
      'threat': threat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abuse: pulumi.decodeInput(
        map['abuse'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      authorization: pulumi.decodeInput(
        map['authorization'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cors: pulumi.decodeInput(
        map['cors'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      mediation: pulumi.decodeInput(
        map['mediation'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      mtls: pulumi.decodeInput(
        map['mtls'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      threat: pulumi.decodeInput(
        map['threat'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
