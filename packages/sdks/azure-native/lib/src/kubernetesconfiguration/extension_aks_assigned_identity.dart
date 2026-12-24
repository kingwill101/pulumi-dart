// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aksidentity_type.dart';

/// Identity of the Extension resource in an AKS cluster
class const ExtensionAksAssignedIdentity({
  /// The identity type.
  final pulumi.Input<AKSIdentityType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?pulumi.Input.mapOptionalInputValue<AKSIdentityType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        AKSIdentityType.fromValue,
      ),
    );
  }
}
