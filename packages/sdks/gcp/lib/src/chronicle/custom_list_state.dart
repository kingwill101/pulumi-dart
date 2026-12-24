// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomList resources.
class const CustomListState({
  /// The value of the custom list.
  /// Maximum length: 1024 characters
  final pulumi.Input<String?>? category,

  /// Id of the Custom List record.
  final pulumi.Input<String?>? customListId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The key of the custom list.
  /// Maximum length: 2048 characters
  final pulumi.Input<String?>? entityIdentifier,

  /// The environments to which the custom list is associated.
  final pulumi.Input<String?>? environments,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the custom list.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'customListId': ?customListId,
      'deletionPolicy': ?deletionPolicy,
      'entityIdentifier': ?entityIdentifier,
      'environments': ?environments,
      'instance': ?instance,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      customListId: pulumi.decodeOptionalInput(
        map['customListId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      entityIdentifier: pulumi.decodeOptionalInput(
        map['entityIdentifier'],
        pulumi.decodeString,
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        pulumi.decodeString,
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
