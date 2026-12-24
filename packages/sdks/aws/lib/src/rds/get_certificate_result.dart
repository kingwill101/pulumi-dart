// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// ARN of the certificate.
  final String? arn,

  /// Type of certificate. For example, `CA`.
  final String? certificateType,

  /// Boolean whether there is an override for the default certificate identifier.
  final bool? customerOverride,

  /// If there is an override for the default certificate identifier, when the override expires.
  final String? customerOverrideValidTill,
  final bool? defaultForNewLaunches,
  final String? id,
  final bool? latestValidTill,
  final String? region,

  /// Thumbprint of the certificate.
  final String? thumbprint,

  /// [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) of certificate starting validity date.
  final String? validFrom,

  /// [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) of certificate ending validity date.
  final String? validTill,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificateType': ?certificateType,
      'customerOverride': ?customerOverride,
      'customerOverrideValidTill': ?customerOverrideValidTill,
      'defaultForNewLaunches': ?defaultForNewLaunches,
      'id': ?id,
      'latestValidTill': ?latestValidTill,
      'region': ?region,
      'thumbprint': ?thumbprint,
      'validFrom': ?validFrom,
      'validTill': ?validTill,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      certificateType: pulumi.decodeOptional(
        map['certificateType'],
        pulumi.decodeString,
      ),
      customerOverride: pulumi.decodeOptional(
        map['customerOverride'],
        pulumi.decodeBool,
      ),
      customerOverrideValidTill: pulumi.decodeOptional(
        map['customerOverrideValidTill'],
        pulumi.decodeString,
      ),
      defaultForNewLaunches: pulumi.decodeOptional(
        map['defaultForNewLaunches'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latestValidTill: pulumi.decodeOptional(
        map['latestValidTill'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
      validFrom: pulumi.decodeOptional(map['validFrom'], pulumi.decodeString),
      validTill: pulumi.decodeOptional(map['validTill'], pulumi.decodeString),
    );
  }
}
