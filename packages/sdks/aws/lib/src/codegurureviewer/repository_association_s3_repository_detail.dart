// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_association_s3_repository_detail_code_artifact.dart';

class const RepositoryAssociationS3RepositoryDetail({
  /// The name of the S3 bucket used for associating a new S3 repository. Note: The name must begin with `codeguru-reviewer-`.
  final pulumi.Input<String?>? bucketName,
  final pulumi.Input<
    List<RepositoryAssociationS3RepositoryDetailCodeArtifact>?
  >?
  codeArtifacts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'codeArtifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepositoryAssociationS3RepositoryDetailCodeArtifact>,
            List<Map<String, dynamic>>
          >(
            codeArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryAssociationS3RepositoryDetailCodeArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      codeArtifacts: pulumi.decodeOptionalInput(
        map['codeArtifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          RepositoryAssociationS3RepositoryDetailCodeArtifact.fromMap,
        ),
      ),
    );
  }
}
