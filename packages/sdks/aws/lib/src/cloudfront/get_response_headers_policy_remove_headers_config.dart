// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_response_headers_policy_remove_headers_config_item.dart';

class const GetResponseHeadersPolicyRemoveHeadersConfig({
  required final pulumi.Input<
    List<GetResponseHeadersPolicyRemoveHeadersConfigItem>
  >
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          pulumi.Input.mapInputValue<
            List<GetResponseHeadersPolicyRemoveHeadersConfigItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponseHeadersPolicyRemoveHeadersConfigItem,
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
          GetResponseHeadersPolicyRemoveHeadersConfigItem.fromMap,
        ),
      ),
    );
  }
}
