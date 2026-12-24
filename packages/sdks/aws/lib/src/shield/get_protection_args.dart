// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_shield_get_protection_get_protection_args_doc}
/// Arguments for getProtection.
/// {@endtemplate}
/// {@macro pulumi_shield_get_protection_get_protection_args_doc}
class const GetProtectionArgs({
  /// Unique identifier for the protection.
  final pulumi.Input<String?>? protectionId,

  /// ARN of the resource being protected.
  ///
  /// &gt; Exactly one of `protectionId` or `resourceArn` is required.
  final pulumi.Input<String?>? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protectionId': ?protectionId,
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protectionId: pulumi.decodeOptionalInput(
        map['protectionId'],
        pulumi.decodeString,
      ),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
