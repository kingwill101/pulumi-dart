// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_partner_partner_args_doc}
/// The set of arguments for Partner.
/// {@endtemplate}
/// {@macro pulumi_redshift_partner_partner_args_doc}
class const PartnerArgs({
  /// The Amazon Web Services account ID that owns the cluster.
  required final pulumi.Input<String> accountId,

  /// The cluster identifier of the cluster that receives data from the partner.
  required final pulumi.Input<String> clusterIdentifier,

  /// The name of the database that receives data from the partner.
  required final pulumi.Input<String> databaseName,

  /// The name of the partner that is authorized to send data.
  required final pulumi.Input<String> partnerName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'clusterIdentifier': clusterIdentifier,
      'databaseName': databaseName,
      'partnerName': partnerName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      partnerName: pulumi.decodeInput(map['partnerName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
