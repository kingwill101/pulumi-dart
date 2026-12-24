// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicecatalog_appregistry_attribute_group_association_appregistry_attribute_group_association_args_doc}
/// The set of arguments for AppregistryAttributeGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_appregistry_attribute_group_association_appregistry_attribute_group_association_args_doc}
class const AppregistryAttributeGroupAssociationArgs({
  /// ID of the application.
  required final pulumi.Input<String> applicationId,

  /// ID of the attribute group to associate with the application.
  required final pulumi.Input<String> attributeGroupId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'attributeGroupId': attributeGroupId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      attributeGroupId: pulumi.decodeInput(
        map['attributeGroupId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
