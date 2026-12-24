// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ParamKind is a tuple of Group Kind and Version.
class const ParamKindPatchAdmissionregistrationK8sIoV1alpha1({
  /// apiVersion is the API group version the resources belong to. In format of "group/version". Required.
  final pulumi.Input<String?>? apiVersion,

  /// kind is the API kind the resources belong to. Required.
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiVersion': ?apiVersion, 'kind': ?kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
