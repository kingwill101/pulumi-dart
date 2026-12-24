// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_thing_principal_attachment_thing_principal_attachment_args_doc}
/// The set of arguments for ThingPrincipalAttachment.
/// {@endtemplate}
/// {@macro pulumi_iot_thing_principal_attachment_thing_principal_attachment_args_doc}
class const ThingPrincipalAttachmentArgs({
  /// The AWS IoT Certificate ARN or Amazon Cognito Identity ID.
  required final pulumi.Input<String> principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the thing.
  required final pulumi.Input<String> thing,

  /// The type of relationship to specify when attaching a principal to a thing. Valid values are `EXCLUSIVE_THING` (the thing will be the only one attached to the principal) or `NON_EXCLUSIVE_THING` (multiple things can be attached to the principal). Defaults to `NON_EXCLUSIVE_THING`.
  final pulumi.Input<String?>? thingPrincipalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principal': principal,
      'region': ?region,
      'thing': thing,
      'thingPrincipalType': ?thingPrincipalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      thing: pulumi.decodeInput(map['thing'], pulumi.decodeString),
      thingPrincipalType: pulumi.decodeOptionalInput(
        map['thingPrincipalType'],
        pulumi.decodeString,
      ),
    );
  }
}
