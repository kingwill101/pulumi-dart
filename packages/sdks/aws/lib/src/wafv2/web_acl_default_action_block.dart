// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_default_action_block_custom_response.dart';

class const WebAclDefaultActionBlock({
  /// Custom response for the web request. See `customResponse` below for details.
  final pulumi.Input<WebAclDefaultActionBlockCustomResponse?>? customResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResponse':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclDefaultActionBlockCustomResponse,
            Map<String, dynamic>
          >(customResponse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResponse: pulumi.decodeOptionalObjectInput(
        map['customResponse'],
        WebAclDefaultActionBlockCustomResponse.fromMap,
      ),
    );
  }
}
