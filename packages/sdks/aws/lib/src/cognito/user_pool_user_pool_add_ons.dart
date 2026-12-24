// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_pool_user_pool_add_ons_advanced_security_additional_flows.dart';

class const UserPoolUserPoolAddOns({
  /// A block to specify the threat protection configuration options for additional authentication types in your user pool, including custom authentication. Detailed below.
  final pulumi.Input<UserPoolUserPoolAddOnsAdvancedSecurityAdditionalFlows?>?
  advancedSecurityAdditionalFlows,

  /// Mode for advanced security, must be one of `OFF`, `AUDIT` or `ENFORCED`.
  required final pulumi.Input<String> advancedSecurityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSecurityAdditionalFlows':
          ?pulumi.Input.mapOptionalInputValue<
            UserPoolUserPoolAddOnsAdvancedSecurityAdditionalFlows,
            Map<String, dynamic>
          >(advancedSecurityAdditionalFlows, (value) => value.toMap()),
      'advancedSecurityMode': advancedSecurityMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSecurityAdditionalFlows: pulumi.decodeOptionalObjectInput(
        map['advancedSecurityAdditionalFlows'],
        UserPoolUserPoolAddOnsAdvancedSecurityAdditionalFlows.fromMap,
      ),
      advancedSecurityMode: pulumi.decodeInput(
        map['advancedSecurityMode'],
        pulumi.decodeString,
      ),
    );
  }
}
