// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_set_definition_version_response.dart';

/// Result data returned by listPolicySetDefinitionVersionAllAtManagementGroup.
class const ListPolicySetDefinitionVersionAllAtManagementGroupResult({
  /// The URL to use for getting the next set of results.
  final String? nextLink,

  /// An array of policy set definition versions.
  final List<PolicySetDefinitionVersionResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PolicySetDefinitionVersionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicySetDefinitionVersionResponse.fromMap,
        ),
      ),
    );
  }
}
