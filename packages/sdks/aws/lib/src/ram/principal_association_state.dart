// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PrincipalAssociation resources.
class const PrincipalAssociationState({
  /// Principal to associate with the resource share. Possible values are an AWS account ID, an AWS Organizations Organization ARN, or an AWS Organizations Organization Unit ARN.
  final pulumi.Input<String?>? principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the resource share.
  final pulumi.Input<String?>? resourceShareArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principal': ?principal,
      'region': ?region,
      'resourceShareArn': ?resourceShareArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principal: pulumi.decodeOptionalInput(
        map['principal'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceShareArn: pulumi.decodeOptionalInput(
        map['resourceShareArn'],
        pulumi.decodeString,
      ),
    );
  }
}
