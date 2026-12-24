// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_association_kms_key_details.dart';
import 'repository_association_repository.dart';

/// {@template pulumi_codegurureviewer_repository_association_repository_association_args_doc}
/// The set of arguments for RepositoryAssociation.
/// {@endtemplate}
/// {@macro pulumi_codegurureviewer_repository_association_repository_association_args_doc}
class const RepositoryAssociationArgs({
  /// An object describing the KMS key to associate. Block is documented below.
  final pulumi.Input<RepositoryAssociationKmsKeyDetails?>? kmsKeyDetails,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// An object describing the repository to associate. Valid values: `bitbucket`, `codecommit`, `githubEnterpriseServer`, or `s3Bucket`. Block is documented below. Note: for repositories that leverage CodeStar connections (ex. `bitbucket`, `githubEnterpriseServer`) the connection must be in `Available` status prior to creating this resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<RepositoryAssociationRepository> repository,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyDetails':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryAssociationKmsKeyDetails,
            Map<String, dynamic>
          >(kmsKeyDetails, (value) => value.toMap()),
      'region': ?region,
      'repository':
          pulumi.Input.mapInputValue<
            RepositoryAssociationRepository,
            Map<String, dynamic>
          >(repository, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyDetails: pulumi.decodeOptionalObjectInput(
        map['kmsKeyDetails'],
        RepositoryAssociationKmsKeyDetails.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repository: pulumi.decodeObjectInput(
        map['repository'],
        RepositoryAssociationRepository.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
