// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProtection.
class const GetProtectionResult({
  final String? id,

  /// Name of the protection.
  final String? name,

  /// ARN of the protection.
  final String? protectionArn,
  final String? protectionId,
  final String? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'protectionArn': ?protectionArn,
      'protectionId': ?protectionId,
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protectionArn: pulumi.decodeOptional(
        map['protectionArn'],
        pulumi.decodeString,
      ),
      protectionId: pulumi.decodeOptional(
        map['protectionId'],
        pulumi.decodeString,
      ),
      resourceArn: pulumi.decodeOptional(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
