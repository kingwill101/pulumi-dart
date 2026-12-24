// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provisioning_issue_properties_response.dart';

/// Describes Provisioning issue for given Network Security Perimeter configuration
class const ProvisioningIssueResponse({
  /// Name of the issue
  final pulumi.Input<String?>? name,

  /// Properties of Provisioning Issue
  required final pulumi.Input<ProvisioningIssuePropertiesResponse> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          pulumi.Input.mapInputValue<
            ProvisioningIssuePropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ProvisioningIssuePropertiesResponse.fromMap,
      ),
    );
  }
}
