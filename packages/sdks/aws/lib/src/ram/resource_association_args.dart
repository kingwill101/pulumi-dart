// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ram_resource_association_resource_association_args_doc}
/// The set of arguments for ResourceAssociation.
/// {@endtemplate}
/// {@macro pulumi_ram_resource_association_resource_association_args_doc}
class const ResourceAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the resource to associate with the RAM Resource Share.
  required final pulumi.Input<String> resourceArn,

  /// ARN of the RAM Resource Share.
  required final pulumi.Input<String> resourceShareArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceArn': resourceArn,
      'resourceShareArn': resourceShareArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      resourceShareArn: pulumi.decodeInput(
        map['resourceShareArn'],
        pulumi.decodeString,
      ),
    );
  }
}
