// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_get_certificate_get_certificate_args_doc}
/// Arguments for getCertificate.
/// {@endtemplate}
/// {@macro pulumi_rds_get_certificate_get_certificate_args_doc}
class const GetCertificateArgs({
  /// When enabled, returns the default certificate for new RDS instances.
  final pulumi.Input<bool?>? defaultForNewLaunches,

  /// Certificate identifier. For example, `rds-ca-2019`.
  final pulumi.Input<String?>? id,

  /// When enabled, returns the certificate with the latest `ValidTill`.
  final pulumi.Input<bool?>? latestValidTill,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultForNewLaunches': ?defaultForNewLaunches,
      'id': ?id,
      'latestValidTill': ?latestValidTill,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultForNewLaunches: pulumi.decodeOptionalInput(
        map['defaultForNewLaunches'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      latestValidTill: pulumi.decodeOptionalInput(
        map['latestValidTill'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
