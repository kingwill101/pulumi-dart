// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_get_dicom_service_get_dicom_service_args_doc}
/// Arguments for getDicomService.
/// {@endtemplate}
/// {@macro pulumi_healthcare_get_dicom_service_get_dicom_service_args_doc}
class const GetDicomServiceArgs({
  /// The name of the Healthcare DICOM Service
  required final pulumi.Input<String> name,

  /// The ID of the Healthcare Workspace in which the Healthcare DICOM Service exists.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'workspaceId': workspaceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
