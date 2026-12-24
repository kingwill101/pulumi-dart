// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EnvironmentGroup resources.
class const EnvironmentGroupState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The EnvironmentGroup description.
  /// This value is optional. This value should be up to
  /// 250 characters, and valid characters are /a-z-/.
  final pulumi.Input<String?>? description,

  /// The group name.
  final pulumi.Input<String?>? displayName,

  /// Id of the environment group record.
  final pulumi.Input<String?>? environmentGroupId,

  /// The environment IDs for the group.
  final pulumi.Input<List<String>?>? environmentsIds,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the environment group.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/environmentGroups/{environment_group}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'environmentGroupId': ?environmentGroupId,
      'environmentsIds': ?environmentsIds,
      'instance': ?instance,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      environmentGroupId: pulumi.decodeOptionalInput(
        map['environmentGroupId'],
        pulumi.decodeString,
      ),
      environmentsIds: pulumi.decodeOptionalInput(
        map['environmentsIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
    );
  }
}
