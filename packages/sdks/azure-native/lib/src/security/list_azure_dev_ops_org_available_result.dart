// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_dev_ops_org_response.dart';

/// Result data returned by listAzureDevOpsOrgAvailable.
class const ListAzureDevOpsOrgAvailableResult({
  /// Gets or sets next link to scroll over the results.
  final String? nextLink,

  /// Gets or sets list of resources.
  final List<AzureDevOpsOrgResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<AzureDevOpsOrgResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, AzureDevOpsOrgResponse.fromMap),
      ),
    );
  }
}
