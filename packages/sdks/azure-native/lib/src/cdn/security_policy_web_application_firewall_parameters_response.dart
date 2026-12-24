// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';
import 'security_policy_web_application_firewall_association_response.dart';

/// The json object containing security policy waf parameters
class const SecurityPolicyWebApplicationFirewallParametersResponse({
  /// Waf associations
  final pulumi.Input<
    List<SecurityPolicyWebApplicationFirewallAssociationResponse>?
  >?
  associations,

  /// The type of the Security policy to create.
  /// Expected value is 'WebApplicationFirewall'.
  required final pulumi.Input<String> type,

  /// Resource ID.
  final pulumi.Input<ResourceReferenceResponse?>? wafPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityPolicyWebApplicationFirewallAssociationResponse>,
            List<Map<String, dynamic>>
          >(
            associations,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyWebApplicationFirewallAssociationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'wafPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(wafPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associations: pulumi.decodeOptionalInput(
        map['associations'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyWebApplicationFirewallAssociationResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      wafPolicy: pulumi.decodeOptionalObjectInput(
        map['wafPolicy'],
        ResourceReferenceResponse.fromMap,
      ),
    );
  }
}
