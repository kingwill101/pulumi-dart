// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_access_control_attributes_attribute_value.dart';

class const InstanceAccessControlAttributesAttribute({
  /// The name of the attribute associated with your identities in your identity source. This is used to map a specified attribute in your identity source with an attribute in AWS SSO.
  required final pulumi.Input<String> key,

  /// The value used for mapping a specified attribute to an identity source. See AccessControlAttributeValue
  required final pulumi.Input<
    List<InstanceAccessControlAttributesAttributeValue>
  >
  values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'values':
          pulumi.Input.mapInputValue<
            List<InstanceAccessControlAttributesAttributeValue>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceAccessControlAttributesAttributeValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceAccessControlAttributesAttributeValue.fromMap,
        ),
      ),
    );
  }
}
