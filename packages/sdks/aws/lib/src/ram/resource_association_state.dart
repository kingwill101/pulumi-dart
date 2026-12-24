// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ResourceAssociation resources.
class const ResourceAssociationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the resource to associate with the RAM Resource Share.
  final pulumi.Input<String?>? resourceArn,

  /// ARN of the RAM Resource Share.
  final pulumi.Input<String?>? resourceShareArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceArn': ?resourceArn,
      'resourceShareArn': ?resourceShareArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      resourceShareArn: pulumi.decodeOptionalInput(
        map['resourceShareArn'],
        pulumi.decodeString,
      ),
    );
  }
}
