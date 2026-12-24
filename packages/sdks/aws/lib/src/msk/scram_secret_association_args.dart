// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_msk_scram_secret_association_scram_secret_association_args_doc}
/// The set of arguments for ScramSecretAssociation.
/// {@endtemplate}
/// {@macro pulumi_msk_scram_secret_association_scram_secret_association_args_doc}
class const ScramSecretAssociationArgs({
  /// ARN of the MSK cluster.
  required final pulumi.Input<String> clusterArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS Secrets Manager secret ARNs.
  required final pulumi.Input<List<String>> secretArnLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterArn': clusterArn,
      'region': ?region,
      'secretArnLists': secretArnLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArn: pulumi.decodeInput(map['clusterArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretArnLists: pulumi.decodeInput(
        map['secretArnLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
