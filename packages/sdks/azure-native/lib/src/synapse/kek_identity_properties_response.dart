// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Key encryption key properties
class const KekIdentityPropertiesResponse({
  /// Boolean specifying whether to use system assigned identity or not
  final pulumi.Input<dynamic>? useSystemAssignedIdentity,

  /// User assigned identity resource Id
  final pulumi.Input<String?>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'useSystemAssignedIdentity': ?useSystemAssignedIdentity,
      'userAssignedIdentity': ?userAssignedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useSystemAssignedIdentity: pulumi.decodeOptionalInput(
        map['useSystemAssignedIdentity'],
        (value) => value,
      ),
      userAssignedIdentity: pulumi.decodeOptionalInput(
        map['userAssignedIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
