// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The share setting for reservations and sole tenancy node groups.
class const ShareSettingsResponseComputeBeta({
  /// A map of project id and project config. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  required final pulumi.Input<Map<String, String>> projectMap,

  /// A List of Project names to specify consumer projects for this shared-reservation. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  required final pulumi.Input<List<String>> projects,

  /// Type of sharing for this shared-reservation
  required final pulumi.Input<String> shareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectMap': projectMap,
      'projects': projects,
      'shareType': shareType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectMap: pulumi.decodeInput(
        map['projectMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      projects: pulumi.decodeInput(
        map['projects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shareType: pulumi.decodeInput(map['shareType'], pulumi.decodeString),
    );
  }
}
