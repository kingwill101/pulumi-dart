// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_initial_config.dart';
import 'repository_scan_config.dart';
import 'repository_uri.dart';

/// Input properties used for looking up and filtering Repository resources.
class const RepositoryState({
  /// Time the repository was created in UTC.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to PREVENT.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the repository, which cannot exceed 500 characters.
  final pulumi.Input<String?>? description,

  /// Initial configurations for the repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryInitialConfig?>? initialConfig,

  /// The name of the instance in which the repository is hosted.
  final pulumi.Input<String?>? instance,

  /// The location for the Repository.
  final pulumi.Input<String?>? location,

  /// The resource name for the Repository.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID for the Repository.
  final pulumi.Input<String?>? repositoryId,

  /// Provides configuration for scanning.
  /// Structure is documented below.
  final pulumi.Input<RepositoryScanConfig?>? scanConfig,

  /// Repository level service account.
  final pulumi.Input<String?>? serviceAccount,

  /// Unique identifier of the repository.
  final pulumi.Input<String?>? uid,

  /// Time the repository was updated in UTC.
  final pulumi.Input<String?>? updateTime,

  /// URIs for the repository.
  /// Structure is documented below.
  final pulumi.Input<List<RepositoryUri>?>? uris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'initialConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryInitialConfig,
            Map<String, dynamic>
          >(initialConfig, (value) => value.toMap()),
      'instance': ?instance,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'repositoryId': ?repositoryId,
      'scanConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryScanConfig,
            Map<String, dynamic>
          >(scanConfig, (value) => value.toMap()),
      'serviceAccount': ?serviceAccount,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'uris':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepositoryUri>,
            List<Map<String, dynamic>>
          >(
            uris,
            (value) =>
                pulumi.Input.encodeList<RepositoryUri, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      initialConfig: pulumi.decodeOptionalObjectInput(
        map['initialConfig'],
        RepositoryInitialConfig.fromMap,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptionalInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      scanConfig: pulumi.decodeOptionalObjectInput(
        map['scanConfig'],
        RepositoryScanConfig.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      uris: pulumi.decodeOptionalInput(
        map['uris'],
        (value) => pulumi.decodeObjectList(value, RepositoryUri.fromMap),
      ),
    );
  }
}
