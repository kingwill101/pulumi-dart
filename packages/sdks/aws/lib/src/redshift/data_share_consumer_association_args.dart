// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_data_share_consumer_association_data_share_consumer_association_args_doc}
/// The set of arguments for DataShareConsumerAssociation.
/// {@endtemplate}
/// {@macro pulumi_redshift_data_share_consumer_association_data_share_consumer_association_args_doc}
class const DataShareConsumerAssociationArgs({
  /// Whether to allow write operations for a datashare.
  final pulumi.Input<bool?>? allowWrites,

  /// Whether the datashare is associated with the entire account. Conflicts with `consumerArn` and `consumerRegion`.
  final pulumi.Input<bool?>? associateEntireAccount,

  /// ARN of the consumer that is associated with the datashare. Conflicts with `associateEntireAccount` and `consumerRegion`.
  final pulumi.Input<String?>? consumerArn,

  /// From a datashare consumer account, associates a datashare with all existing and future namespaces in the specified AWS Region. Conflicts with `associateEntireAccount` and `consumerArn`.
  final pulumi.Input<String?>? consumerRegion,

  /// ARN of the datashare that the consumer is to use with the account or the namespace.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> dataShareArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowWrites': ?allowWrites,
      'associateEntireAccount': ?associateEntireAccount,
      'consumerArn': ?consumerArn,
      'consumerRegion': ?consumerRegion,
      'dataShareArn': dataShareArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowWrites: pulumi.decodeOptionalInput(
        map['allowWrites'],
        pulumi.decodeBool,
      ),
      associateEntireAccount: pulumi.decodeOptionalInput(
        map['associateEntireAccount'],
        pulumi.decodeBool,
      ),
      consumerArn: pulumi.decodeOptionalInput(
        map['consumerArn'],
        pulumi.decodeString,
      ),
      consumerRegion: pulumi.decodeOptionalInput(
        map['consumerRegion'],
        pulumi.decodeString,
      ),
      dataShareArn: pulumi.decodeInput(
        map['dataShareArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
