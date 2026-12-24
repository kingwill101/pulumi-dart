// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_response_headers_policy_custom_headers_config_item.dart';

class const GetResponseHeadersPolicyCustomHeadersConfig({
  required final pulumi.Input<
    List<GetResponseHeadersPolicyCustomHeadersConfigItem>
  >
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          pulumi.Input.mapInputValue<
            List<GetResponseHeadersPolicyCustomHeadersConfigItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponseHeadersPolicyCustomHeadersConfigItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicyCustomHeadersConfigItem.fromMap,
        ),
      ),
    );
  }
}
