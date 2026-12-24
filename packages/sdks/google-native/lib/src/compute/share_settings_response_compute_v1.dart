// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The share setting for reservations and sole tenancy node groups.
class const ShareSettingsResponseComputeV1({
  /// A map of project id and project config. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  required final pulumi.Input<Map<String, String>> projectMap,

  /// Type of sharing for this shared-reservation
  required final pulumi.Input<String> shareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectMap': projectMap, 'shareType': shareType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectMap: pulumi.decodeInput(
        map['projectMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      shareType: pulumi.decodeInput(map['shareType'], pulumi.decodeString),
    );
  }
}
