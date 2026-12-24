// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcareapis_get_fhir_service_args_doc}
/// Arguments for getFhirService.
/// {@endtemplate}
/// {@macro pulumi_healthcareapis_get_fhir_service_args_doc}
class const GetFhirServiceArgs({
  /// The name of FHIR Service resource.
  required final pulumi.Input<String> fhirServiceName,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of workspace resource.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fhirServiceName': fhirServiceName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fhirServiceName: pulumi.decodeInput(
        map['fhirServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
