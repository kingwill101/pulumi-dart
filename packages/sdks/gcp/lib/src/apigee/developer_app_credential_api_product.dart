// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeveloperAppCredentialApiProduct({
  /// (Output)
  /// Name of the API product.
  final pulumi.Input<String?>? apiproduct,

  /// Status of the credential. Valid values include approved or revoked.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiproduct': ?apiproduct, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiproduct: pulumi.decodeOptionalInput(
        map['apiproduct'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
