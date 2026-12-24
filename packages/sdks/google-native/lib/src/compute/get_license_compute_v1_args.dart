// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_v1_get_license_compute_v1_args_doc}
/// Arguments for getLicense.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_get_license_compute_v1_args_doc}
class const GetLicenseComputeV1Args({
  required final pulumi.Input<String> license,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'license': license, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      license: pulumi.decodeInput(map['license'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
