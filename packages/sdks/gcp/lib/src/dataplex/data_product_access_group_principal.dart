// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataProductAccessGroupPrincipal({
  /// Email of the Google Group.
  final pulumi.Input<String?>? googleGroup,

  /// Specifies the email of the producer service account.
  final pulumi.Input<String?>? serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleGroup': ?googleGroup,
      'serviceAccount': ?serviceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleGroup: pulumi.decodeOptionalInput(
        map['googleGroup'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
