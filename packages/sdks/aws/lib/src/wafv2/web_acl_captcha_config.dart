// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_captcha_config_immunity_time_property.dart';

class const WebAclCaptchaConfig({
  /// Custom immunity time. See `immunityTimeProperty` below for details.
  final pulumi.Input<WebAclCaptchaConfigImmunityTimeProperty?>?
  immunityTimeProperty,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'immunityTimeProperty':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclCaptchaConfigImmunityTimeProperty,
            Map<String, dynamic>
          >(immunityTimeProperty, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immunityTimeProperty: pulumi.decodeOptionalObjectInput(
        map['immunityTimeProperty'],
        WebAclCaptchaConfigImmunityTimeProperty.fromMap,
      ),
    );
  }
}
