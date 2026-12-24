// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PhoneNumberContactFlowAssociation resources.
class const PhoneNumberContactFlowAssociationState({
  /// Contact flow ID.
  final pulumi.Input<String?>? contactFlowId,

  /// Amazon Connect instance ID.
  final pulumi.Input<String?>? instanceId,

  /// Phone number ID.
  final pulumi.Input<String?>? phoneNumberId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactFlowId': ?contactFlowId,
      'instanceId': ?instanceId,
      'phoneNumberId': ?phoneNumberId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactFlowId: pulumi.decodeOptionalInput(
        map['contactFlowId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      phoneNumberId: pulumi.decodeOptionalInput(
        map['phoneNumberId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
