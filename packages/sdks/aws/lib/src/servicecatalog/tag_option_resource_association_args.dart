// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicecatalog_tag_option_resource_association_tag_option_resource_association_args_doc}
/// The set of arguments for TagOptionResourceAssociation.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_tag_option_resource_association_tag_option_resource_association_args_doc}
class const TagOptionResourceAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource identifier.
  required final pulumi.Input<String> resourceId,

  /// Tag Option identifier.
  required final pulumi.Input<String> tagOptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceId': resourceId,
      'tagOptionId': tagOptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      tagOptionId: pulumi.decodeInput(map['tagOptionId'], pulumi.decodeString),
    );
  }
}
