// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Solution properties supported by the OperationsManagement resource provider.
class const SolutionPropertiesResponse({
  /// The azure resources that will be contained within the solutions. They will be locked and gets deleted automatically when the solution is deleted.
  final pulumi.Input<List<String>?>? containedResources,

  /// The provisioning state for the solution.
  required final pulumi.Input<String> provisioningState,

  /// The resources that will be referenced from this solution. Deleting any of those solution out of band will break the solution.
  final pulumi.Input<List<String>?>? referencedResources,

  /// The azure resourceId for the workspace where the solution will be deployed/enabled.
  required final pulumi.Input<String> workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containedResources': ?containedResources,
      'provisioningState': provisioningState,
      'referencedResources': ?referencedResources,
      'workspaceResourceId': workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containedResources: pulumi.decodeOptionalInput(
        map['containedResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      referencedResources: pulumi.decodeOptionalInput(
        map['referencedResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceResourceId: pulumi.decodeInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
