// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Space resources.
class const SpaceState({
  /// Space creation timestamp.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description for the space.
  final pulumi.Input<String?>? description,

  /// Display name for the space.
  final pulumi.Input<String?>? displayName,

  /// Flag to enable Google opinionated shared templates.
  final pulumi.Input<bool?>? enableGcpSharedTemplates,

  /// An existing Google Cloud Storage bucket that you want to use instead of
  /// creating a new bucket during Application Design Center setup. If not
  /// provided, a default bucket is created during setup. The bucket must exist
  /// in the same project as the space. Format: {bucket_name}
  final pulumi.Input<String?>? gcsBucket,

  /// The location of the space.
  final pulumi.Input<String?>? location,

  /// Identifier. The space name.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID of the space.
  final pulumi.Input<String?>? spaceId,

  /// Input only. Resource Manager tags to bind to the space at creation, as a
  /// map of namespaced tag keys to tag value short names, for example
  /// `{"123/environment" = "production"}`. For more information, see
  /// https://cloud.google.com/resource-manager/docs/tags/tags-overview.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Space update timestamp.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'enableGcpSharedTemplates': ?enableGcpSharedTemplates,
      'gcsBucket': ?gcsBucket,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'spaceId': ?spaceId,
      'tags': ?tags,
      'updateTime': ?updateTime,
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
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableGcpSharedTemplates: pulumi.decodeOptionalInput(
        map['enableGcpSharedTemplates'],
        pulumi.decodeBool,
      ),
      gcsBucket: pulumi.decodeOptionalInput(
        map['gcsBucket'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      spaceId: pulumi.decodeOptionalInput(map['spaceId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
