// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_hsm_configuration_hsm_configuration_args_doc}
/// The set of arguments for HsmConfiguration.
/// {@endtemplate}
/// {@macro pulumi_redshift_hsm_configuration_hsm_configuration_args_doc}
class const HsmConfigurationArgs({
  /// A text description of the HSM configuration to be created.
  required final pulumi.Input<String> description,

  /// The identifier to be assigned to the new Amazon Redshift HSM configuration.
  required final pulumi.Input<String> hsmConfigurationIdentifier,

  /// The IP address that the Amazon Redshift cluster must use to access the HSM.
  required final pulumi.Input<String> hsmIpAddress,

  /// The name of the partition in the HSM where the Amazon Redshift clusters will store their database encryption keys.
  required final pulumi.Input<String> hsmPartitionName,

  /// The password required to access the HSM partition.
  required final pulumi.Input<String> hsmPartitionPassword,

  /// The HSMs public certificate file. When using Cloud HSM, the file name is server.pem.
  required final pulumi.Input<String> hsmServerPublicCertificate,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'hsmConfigurationIdentifier': hsmConfigurationIdentifier,
      'hsmIpAddress': hsmIpAddress,
      'hsmPartitionName': hsmPartitionName,
      'hsmPartitionPassword': hsmPartitionPassword,
      'hsmServerPublicCertificate': hsmServerPublicCertificate,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      hsmConfigurationIdentifier: pulumi.decodeInput(
        map['hsmConfigurationIdentifier'],
        pulumi.decodeString,
      ),
      hsmIpAddress: pulumi.decodeInput(
        map['hsmIpAddress'],
        pulumi.decodeString,
      ),
      hsmPartitionName: pulumi.decodeInput(
        map['hsmPartitionName'],
        pulumi.decodeString,
      ),
      hsmPartitionPassword: pulumi.decodeInput(
        map['hsmPartitionPassword'],
        pulumi.decodeString,
      ),
      hsmServerPublicCertificate: pulumi.decodeInput(
        map['hsmServerPublicCertificate'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
