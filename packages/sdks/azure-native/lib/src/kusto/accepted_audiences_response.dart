// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an accepted audience trusted by the cluster.
class const AcceptedAudiencesResponse({
  /// GUID or valid URL representing an accepted audience.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
