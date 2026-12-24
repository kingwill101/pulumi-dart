// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_attribute_value_response.dart';

/// Definition of awsEc2AccountAttribute
class const AwsEc2AccountAttributePropertiesResponse({
  /// &lt;p&gt;The name of the account attribute.&lt;/p&gt;
  final pulumi.Input<String?>? attributeName,

  /// &lt;p&gt;The values for the account attribute.&lt;/p&gt;
  final pulumi.Input<List<AccountAttributeValueResponse>?>? attributeValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': ?attributeName,
      'attributeValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountAttributeValueResponse>,
            List<Map<String, dynamic>>
          >(
            attributeValues,
            (value) =>
                pulumi.Input.encodeList<
                  AccountAttributeValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeOptionalInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      attributeValues: pulumi.decodeOptionalInput(
        map['attributeValues'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountAttributeValueResponse.fromMap,
        ),
      ),
    );
  }
}
