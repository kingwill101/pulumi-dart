// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ARM IDs of the target assessments.
class const TargetAssessmentArmIdsResponse({
  /// ARM ID for Azure Kubernetes Service assessment.
  final pulumi.Input<String?>? aks,

  /// ARM ID for Azure App Service assessment.
  final pulumi.Input<String?>? azureAppService,

  /// ARM ID for Azure App Service Container assessment.
  final pulumi.Input<String?>? azureAppServiceContainer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aks': ?aks,
      'azureAppService': ?azureAppService,
      'azureAppServiceContainer': ?azureAppServiceContainer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aks: pulumi.decodeOptionalInput(map['aks'], pulumi.decodeString),
      azureAppService: pulumi.decodeOptionalInput(
        map['azureAppService'],
        pulumi.decodeString,
      ),
      azureAppServiceContainer: pulumi.decodeOptionalInput(
        map['azureAppServiceContainer'],
        pulumi.decodeString,
      ),
    );
  }
}
