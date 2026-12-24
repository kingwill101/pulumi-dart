// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_group_repository.dart';

/// Input properties used for looking up and filtering RepositoryGroup resources.
class const RepositoryGroupState({
  /// Required. Id of the Code Repository Index.
  final pulumi.Input<String?>? codeRepositoryIndex,

  /// Output only. Create time stamp.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Optional. Labels as key value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the Code Repository Index, for example `us-central1`.
  final pulumi.Input<String?>? location,

  /// Immutable. Identifier. Name of Repository Group.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Required. List of repositories to group.
  /// Structure is documented below.
  final pulumi.Input<List<RepositoryGroupRepository>?>? repositories,

  /// Required. Id of the Repository Group.
  final pulumi.Input<String?>? repositoryGroupId,

  /// Output only. Update time stamp.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeRepositoryIndex': ?codeRepositoryIndex,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'repositories':
          ?pulumi.Input.mapOptionalInputValue<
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
      'repositoryGroupId': ?repositoryGroupId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeRepositoryIndex: pulumi.decodeOptionalInput(
        map['codeRepositoryIndex'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      repositories: pulumi.decodeOptionalInput(
        map['repositories'],
        (value) =>
            pulumi.decodeObjectList(value, RepositoryGroupRepository.fromMap),
      ),
      repositoryGroupId: pulumi.decodeOptionalInput(
        map['repositoryGroupId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
