// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_access_control_attributes_attribute.dart';

/// {@template pulumi_ssoadmin_instance_access_control_attributes_instance_access_control_attributes_args_doc}
/// The set of arguments for InstanceAccessControlAttributes.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_instance_access_control_attributes_instance_access_control_attributes_args_doc}
class const InstanceAccessControlAttributesArgs({
  /// See AccessControlAttribute for more details.
  required final pulumi.Input<List<InstanceAccessControlAttributesAttribute>>
  attributes,

  /// ARN of the SSO Instance.
  required final pulumi.Input<String> instanceArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          pulumi.Input.mapInputValue<
            List<InstanceAccessControlAttributesAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceAccessControlAttributesAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceArn': instanceArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceAccessControlAttributesAttribute.fromMap,
        ),
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
