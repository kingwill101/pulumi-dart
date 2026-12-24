// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activated_resource_reference.dart';

/// settings for security policy patterns to match
class const SecurityPolicyWebApplicationFirewallAssociation({
  /// List of domains.
  final pulumi.Input<List<ActivatedResourceReference>?>? domains,

  /// List of paths
  final pulumi.Input<List<String>?>? patternsToMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivatedResourceReference>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  ActivatedResourceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'patternsToMatch': ?patternsToMatch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) =>
            pulumi.decodeObjectList(value, ActivatedResourceReference.fromMap),
      ),
      patternsToMatch: pulumi.decodeOptionalInput(
        map['patternsToMatch'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
