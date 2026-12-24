// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_challenge_config_immunity_time_property.dart';

class const WebAclRuleChallengeConfig({
  /// Immunity time configuration. See Immunity Time Property below.
  final pulumi.Input<WebAclRuleChallengeConfigImmunityTimeProperty?>?
  immunityTimeProperty,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'immunityTimeProperty':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleChallengeConfigImmunityTimeProperty,
            Map<String, dynamic>
          >(immunityTimeProperty, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immunityTimeProperty: pulumi.decodeOptionalObjectInput(
        map['immunityTimeProperty'],
        WebAclRuleChallengeConfigImmunityTimeProperty.fromMap,
      ),
    );
  }
}
