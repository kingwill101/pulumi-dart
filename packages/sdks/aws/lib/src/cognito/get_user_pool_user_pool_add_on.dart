// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_pool_user_pool_add_on_advanced_security_additional_flow.dart';

class const GetUserPoolUserPoolAddOn({
  /// A block of the threat protection configuration options for additional authentication types in your user pool, including custom authentication. Detailed below.
  required final pulumi.Input<
    List<GetUserPoolUserPoolAddOnAdvancedSecurityAdditionalFlow>
  >
  advancedSecurityAdditionalFlows,

  /// Mode for advanced security.
  required final pulumi.Input<String> advancedSecurityMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedSecurityAdditionalFlows':
          pulumi.Input.mapInputValue<
            List<GetUserPoolUserPoolAddOnAdvancedSecurityAdditionalFlow>,
            List<Map<String, dynamic>>
          >(
            advancedSecurityAdditionalFlows,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserPoolUserPoolAddOnAdvancedSecurityAdditionalFlow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'advancedSecurityMode': advancedSecurityMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedSecurityAdditionalFlows: pulumi.decodeInput(
        map['advancedSecurityAdditionalFlows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolUserPoolAddOnAdvancedSecurityAdditionalFlow.fromMap,
        ),
      ),
      advancedSecurityMode: pulumi.decodeInput(
        map['advancedSecurityMode'],
        pulumi.decodeString,
      ),
    );
  }
}
