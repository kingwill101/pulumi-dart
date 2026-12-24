// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_group_repository.dart';

/// {@template pulumi_gemini_repository_group_repository_group_args_doc}
/// The set of arguments for RepositoryGroup.
/// {@endtemplate}
/// {@macro pulumi_gemini_repository_group_repository_group_args_doc}
class const RepositoryGroupArgs({
  /// Required. Id of the Code Repository Index.
  required final pulumi.Input<String> codeRepositoryIndex,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. Labels as key value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the Code Repository Index, for example `us-central1`.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Required. List of repositories to group.
  /// Structure is documented below.
  required final pulumi.Input<List<RepositoryGroupRepository>> repositories,

  /// Required. Id of the Repository Group.
  required final pulumi.Input<String> repositoryGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeRepositoryIndex': codeRepositoryIndex,
      'deletionPolicy': ?deletionPolicy,
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'repositories':
          pulumi.Input.mapInputValue<
            List<RepositoryGroupRepository>,
            List<Map<String, dynamic>>
          >(
            repositories,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryGroupRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'repositoryGroupId': repositoryGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeRepositoryIndex: pulumi.decodeInput(
        map['codeRepositoryIndex'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositories: pulumi.decodeInput(
        map['repositories'],
        (value) =>
            pulumi.decodeObjectList(value, RepositoryGroupRepository.fromMap),
      ),
      repositoryGroupId: pulumi.decodeInput(
        map['repositoryGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
