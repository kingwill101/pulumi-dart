// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_chronicle_custom_list_custom_list_args_doc}
/// The set of arguments for CustomList.
/// {@endtemplate}
/// {@macro pulumi_chronicle_custom_list_custom_list_args_doc}
class const CustomListArgs({
  /// The value of the custom list.
  /// Maximum length: 1024 characters
  required final pulumi.Input<String> category,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The key of the custom list.
  /// Maximum length: 2048 characters
  required final pulumi.Input<String> entityIdentifier,

  /// The environments to which the custom list is associated.
  required final pulumi.Input<String> environments,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'deletionPolicy': ?deletionPolicy,
      'entityIdentifier': entityIdentifier,
      'environments': environments,
      'instance': instance,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      entityIdentifier: pulumi.decodeInput(
        map['entityIdentifier'],
        pulumi.decodeString,
      ),
      environments: pulumi.decodeInput(
        map['environments'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
