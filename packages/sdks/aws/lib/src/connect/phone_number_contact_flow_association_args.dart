// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_phone_number_contact_flow_association_phone_number_contact_flow_association_args_doc}
/// The set of arguments for PhoneNumberContactFlowAssociation.
/// {@endtemplate}
/// {@macro pulumi_connect_phone_number_contact_flow_association_phone_number_contact_flow_association_args_doc}
class const PhoneNumberContactFlowAssociationArgs({
  /// Contact flow ID.
  required final pulumi.Input<String> contactFlowId,

  /// Amazon Connect instance ID.
  required final pulumi.Input<String> instanceId,

  /// Phone number ID.
  required final pulumi.Input<String> phoneNumberId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactFlowId': contactFlowId,
      'instanceId': instanceId,
      'phoneNumberId': phoneNumberId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactFlowId: pulumi.decodeInput(
        map['contactFlowId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      phoneNumberId: pulumi.decodeInput(
        map['phoneNumberId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
