// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_security_service_policy_data_policy_option.dart';

class const PolicySecurityServicePolicyData({
  /// Details about the service that are specific to the service type, in JSON format. For service type `SHIELD_ADVANCED`, this is an empty string. Examples depending on `type` can be found in the [AWS Firewall Manager SecurityServicePolicyData API Reference](https://docs.aws.amazon.com/fms/2018-01-01/APIReference/API_SecurityServicePolicyData.html).
  final pulumi.Input<String?>? managedServiceData,

  /// Network Firewall firewall policy options to configure a centralized deployment model. See the `policyOption` block.
  final pulumi.Input<PolicySecurityServicePolicyDataPolicyOption?>?
  policyOption,

  /// Service that the policy uses to protect the resources. For the current list of supported types, refer to the [AWS Firewall Manager SecurityServicePolicyData API Type Reference](https://docs.aws.amazon.com/fms/2018-01-01/APIReference/API_SecurityServicePolicyData.html#fms-Type-SecurityServicePolicyData-Type).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedServiceData': ?managedServiceData,
      'policyOption':
          ?pulumi.Input.mapOptionalInputValue<
            PolicySecurityServicePolicyDataPolicyOption,
            Map<String, dynamic>
          >(policyOption, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedServiceData: pulumi.decodeOptionalInput(
        map['managedServiceData'],
        pulumi.decodeString,
      ),
      policyOption: pulumi.decodeOptionalObjectInput(
        map['policyOption'],
        PolicySecurityServicePolicyDataPolicyOption.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
