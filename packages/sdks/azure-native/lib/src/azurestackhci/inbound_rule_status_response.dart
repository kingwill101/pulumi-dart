// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_rule_status_provisioning_status_response.dart';

/// The observed state of inbound rule
class const InboundRuleStatusResponse({
  /// InboundRule provisioning error code
  final pulumi.Input<String?>? errorCode,

  /// Descriptive error message
  final pulumi.Input<String?>? errorMessage,

  /// InboundRule provisioning status
  final pulumi.Input<InboundRuleStatusProvisioningStatusResponse?>?
  provisioningStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'provisioningStatus':
          ?pulumi.Input.mapOptionalInputValue<
            InboundRuleStatusProvisioningStatusResponse,
            Map<String, dynamic>
          >(provisioningStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      provisioningStatus: pulumi.decodeOptionalObjectInput(
        map['provisioningStatus'],
        InboundRuleStatusProvisioningStatusResponse.fromMap,
      ),
    );
  }
}
