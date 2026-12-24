// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Partner resources.
class const PartnerState({
  /// The Amazon Web Services account ID that owns the cluster.
  final pulumi.Input<String?>? accountId,

  /// The cluster identifier of the cluster that receives data from the partner.
  final pulumi.Input<String?>? clusterIdentifier,

  /// The name of the database that receives data from the partner.
  final pulumi.Input<String?>? databaseName,

  /// The name of the partner that is authorized to send data.
  final pulumi.Input<String?>? partnerName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// (Optional) The partner integration status.
  final pulumi.Input<String?>? status,

  /// (Optional) The status message provided by the partner.
  final pulumi.Input<String?>? statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'clusterIdentifier': ?clusterIdentifier,
      'databaseName': ?databaseName,
      'partnerName': ?partnerName,
      'region': ?region,
      'status': ?status,
      'statusMessage': ?statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      partnerName: pulumi.decodeOptionalInput(
        map['partnerName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
