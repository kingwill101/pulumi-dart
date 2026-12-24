// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The KPI participant profile metadata.
class const KpiParticipantProfilesMetadataResponse({
  /// Name of the type.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'typeName': typeName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
