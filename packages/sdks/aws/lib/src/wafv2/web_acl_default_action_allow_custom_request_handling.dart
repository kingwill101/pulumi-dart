// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_default_action_allow_custom_request_handling_insert_header.dart';

class const WebAclDefaultActionAllowCustomRequestHandling({
  /// `insertHeader` blocks used to define HTTP headers added to the request. See `insertHeader` below for details.
  required final pulumi.Input<
    List<WebAclDefaultActionAllowCustomRequestHandlingInsertHeader>
  >
  insertHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insertHeaders':
          pulumi.Input.mapInputValue<
            List<WebAclDefaultActionAllowCustomRequestHandlingInsertHeader>,
            List<Map<String, dynamic>>
          >(
            insertHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclDefaultActionAllowCustomRequestHandlingInsertHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insertHeaders: pulumi.decodeInput(
        map['insertHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclDefaultActionAllowCustomRequestHandlingInsertHeader.fromMap,
        ),
      ),
    );
  }
}
