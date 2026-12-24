// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_access_control_attributes_attribute.dart';

/// Input properties used for looking up and filtering InstanceAccessControlAttributes resources.
class const InstanceAccessControlAttributesState({
  /// See AccessControlAttribute for more details.
  final pulumi.Input<List<InstanceAccessControlAttributesAttribute>?>?
  attributes,

  /// ARN of the SSO Instance.
  final pulumi.Input<String?>? instanceArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<String?>? status,
  final pulumi.Input<String?>? statusReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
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
      'instanceArn': ?instanceArn,
      'region': ?region,
      'status': ?status,
      'statusReason': ?statusReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceAccessControlAttributesAttribute.fromMap,
        ),
      ),
      instanceArn: pulumi.decodeOptionalInput(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
    );
  }
}
