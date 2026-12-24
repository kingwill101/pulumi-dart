// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicecatalog_get_appregistry_attribute_group_get_appregistry_attribute_group_args_doc}
/// Arguments for getAppregistryAttributeGroup.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_get_appregistry_attribute_group_get_appregistry_attribute_group_args_doc}
class const GetAppregistryAttributeGroupArgs({
  /// ARN of the Attribute Group to find.
  final pulumi.Input<String?>? arn,

  /// ID of the Attribute Group to find.
  final pulumi.Input<String?>? id,

  /// Name of the Attribute Group to find.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// &gt; Exactly one of `arn`, `id`, or `name` must be set.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
