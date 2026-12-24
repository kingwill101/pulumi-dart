// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_pubsub_config.dart';

/// Input properties used for looking up and filtering Repository resources.
class const RepositoryState({
  /// If set to true, skip repository creation if a repository with the same name already exists.
  final pulumi.Input<bool?>? createIgnoreAlreadyExists,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Resource name of the repository, of the form `{{repo}}`.
  /// The repo name may contain slashes. eg, `name/with/slash`
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// How this repository publishes a change in the repository through Cloud Pub/Sub.
  /// Keyed by the topic names.
  /// Structure is documented below.
  final pulumi.Input<List<RepositoryPubsubConfig>?>? pubsubConfigs,

  /// The disk usage of the repo, in bytes.
  final pulumi.Input<int?>? size,

  /// URL to clone the repository from Google Cloud Source Repositories.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createIgnoreAlreadyExists': ?createIgnoreAlreadyExists,
      'deletionPolicy': ?deletionPolicy,
      'name': ?name,
      'project': ?project,
      'pubsubConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepositoryPubsubConfig>,
            List<Map<String, dynamic>>
          >(
            pubsubConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryPubsubConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'size': ?size,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createIgnoreAlreadyExists: pulumi.decodeOptionalInput(
        map['createIgnoreAlreadyExists'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pubsubConfigs: pulumi.decodeOptionalInput(
        map['pubsubConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, RepositoryPubsubConfig.fromMap),
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
