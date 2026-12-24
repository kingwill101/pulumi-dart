// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_default_action_allow_custom_request_handling.dart';

class const WebAclDefaultActionAllow({
  /// Custom handling for the web request. See `customRequestHandling` below for details.
  final pulumi.Input<WebAclDefaultActionAllowCustomRequestHandling?>?
  customRequestHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRequestHandling':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclDefaultActionAllowCustomRequestHandling,
            Map<String, dynamic>
          >(customRequestHandling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRequestHandling: pulumi.decodeOptionalObjectInput(
        map['customRequestHandling'],
        WebAclDefaultActionAllowCustomRequestHandling.fromMap,
      ),
    );
  }
}
