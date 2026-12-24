// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_association_repository_bitbucket.dart';
import 'repository_association_repository_codecommit.dart';
import 'repository_association_repository_github_enterprise_server.dart';
import 'repository_association_repository_s3_bucket.dart';

class const RepositoryAssociationRepository({
  final pulumi.Input<RepositoryAssociationRepositoryBitbucket?>? bitbucket,
  final pulumi.Input<RepositoryAssociationRepositoryCodecommit?>? codecommit,
  final pulumi.Input<RepositoryAssociationRepositoryGithubEnterpriseServer?>?
  githubEnterpriseServer,
  final pulumi.Input<RepositoryAssociationRepositoryS3Bucket?>? s3Bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitbucket':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryAssociationRepositoryBitbucket,
            Map<String, dynamic>
          >(bitbucket, (value) => value.toMap()),
      'codecommit':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryAssociationRepositoryCodecommit,
            Map<String, dynamic>
          >(codecommit, (value) => value.toMap()),
      'githubEnterpriseServer':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryAssociationRepositoryGithubEnterpriseServer,
            Map<String, dynamic>
          >(githubEnterpriseServer, (value) => value.toMap()),
      's3Bucket':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryAssociationRepositoryS3Bucket,
            Map<String, dynamic>
          >(s3Bucket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitbucket: pulumi.decodeOptionalObjectInput(
        map['bitbucket'],
        RepositoryAssociationRepositoryBitbucket.fromMap,
      ),
      codecommit: pulumi.decodeOptionalObjectInput(
        map['codecommit'],
        RepositoryAssociationRepositoryCodecommit.fromMap,
      ),
      githubEnterpriseServer: pulumi.decodeOptionalObjectInput(
        map['githubEnterpriseServer'],
        RepositoryAssociationRepositoryGithubEnterpriseServer.fromMap,
      ),
      s3Bucket: pulumi.decodeOptionalObjectInput(
        map['s3Bucket'],
        RepositoryAssociationRepositoryS3Bucket.fromMap,
      ),
    );
  }
}
