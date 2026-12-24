// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_association_kms_key_details.dart';
import 'repository_association_repository.dart';
import 'repository_association_s3_repository_detail.dart';

/// Input properties used for looking up and filtering RepositoryAssociation resources.
class const RepositoryAssociationState({
  /// ARN identifying the repository association.
  final pulumi.Input<String?>? arn,

  /// The ID of the repository association.
  final pulumi.Input<String?>? associationId,

  /// ARN of an AWS CodeStar Connections connection.
  final pulumi.Input<String?>? connectionArn,

  /// An object describing the KMS key to associate. Block is documented below.
  final pulumi.Input<RepositoryAssociationKmsKeyDetails?>? kmsKeyDetails,

  /// The name of the repository.
  final pulumi.Input<String?>? name,

  /// The owner of the repository.
  final pulumi.Input<String?>? owner,

  /// The provider type of the repository association.
  final pulumi.Input<String?>? providerType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// An object describing the repository to associate. Valid values: `bitbucket`, `codecommit`, `githubEnterpriseServer`, or `s3Bucket`. Block is documented below. Note: for repositories that leverage CodeStar connections (ex. `bitbucket`, `githubEnterpriseServer`) the connection must be in `Available` status prior to creating this resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<RepositoryAssociationRepository?>? repository,
  final pulumi.Input<List<RepositoryAssociationS3RepositoryDetail>?>?
  s3RepositoryDetails,

  /// The state of the repository association.
  final pulumi.Input<String?>? state,

  /// A description of why the repository association is in the current state.
  final pulumi.Input<String?>? stateReason,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associationId': ?associationId,
      'connectionArn': ?connectionArn,
      'kmsKeyDetails':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryAssociationKmsKeyDetails,
            Map<String, dynamic>
          >(kmsKeyDetails, (value) => value.toMap()),
      'name': ?name,
      'owner': ?owner,
      'providerType': ?providerType,
      'region': ?region,
      'repository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryAssociationRepository,
            Map<String, dynamic>
          >(repository, (value) => value.toMap()),
      's3RepositoryDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepositoryAssociationS3RepositoryDetail>,
            List<Map<String, dynamic>>
          >(
            s3RepositoryDetails,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryAssociationS3RepositoryDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'stateReason': ?stateReason,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      connectionArn: pulumi.decodeOptionalInput(
        map['connectionArn'],
        pulumi.decodeString,
      ),
      kmsKeyDetails: pulumi.decodeOptionalObjectInput(
        map['kmsKeyDetails'],
        RepositoryAssociationKmsKeyDetails.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      providerType: pulumi.decodeOptionalInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repository: pulumi.decodeOptionalObjectInput(
        map['repository'],
        RepositoryAssociationRepository.fromMap,
      ),
      s3RepositoryDetails: pulumi.decodeOptionalInput(
        map['s3RepositoryDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          RepositoryAssociationS3RepositoryDetail.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptionalInput(
        map['stateReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
