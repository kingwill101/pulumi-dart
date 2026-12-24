// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';
import 'security_policy_web_application_firewall_association.dart';

/// The json object containing security policy waf parameters
class const SecurityPolicyWebApplicationFirewallParameters({
  /// Waf associations
  final pulumi.Input<List<SecurityPolicyWebApplicationFirewallAssociation>?>?
  associations,

  /// The type of the Security policy to create.
  /// Expected value is 'WebApplicationFirewall'.
  required final pulumi.Input<String> type,

  /// Resource ID.
  final pulumi.Input<ResourceReference?>? wafPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityPolicyWebApplicationFirewallAssociation>,
            List<Map<String, dynamic>>
          >(
            associations,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyWebApplicationFirewallAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'wafPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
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
          SecurityPolicyWebApplicationFirewallAssociation.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      wafPolicy: pulumi.decodeOptionalObjectInput(
        map['wafPolicy'],
        ResourceReference.fromMap,
      ),
    );
  }
}
