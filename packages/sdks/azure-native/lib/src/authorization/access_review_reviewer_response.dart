// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Descriptor for what needs to be reviewed
class const AccessReviewReviewerResponse({
  /// The id of the reviewer(user/servicePrincipal)
  final pulumi.Input<String?>? principalId,

  /// The identity type : user/servicePrincipal
  required final pulumi.Input<String> principalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': ?principalId,
      'principalType': principalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
    );
  }
}
