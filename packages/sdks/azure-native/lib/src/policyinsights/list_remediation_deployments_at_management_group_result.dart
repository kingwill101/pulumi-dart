// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remediation_deployment_response.dart';

/// Result data returned by listRemediationDeploymentsAtManagementGroup.
class const ListRemediationDeploymentsAtManagementGroupResult({
  /// The link to the next page of items
  final String? nextLink,

  /// The RemediationDeployment items on this page
  final List<RemediationDeploymentResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RemediationDeploymentResponse,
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
          RemediationDeploymentResponse.fromMap,
        ),
      ),
    );
  }
}
