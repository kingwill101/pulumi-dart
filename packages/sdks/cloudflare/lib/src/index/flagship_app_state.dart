// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FlagshipApp resources.
class const FlagshipAppState({
  /// Cloudflare account ID that owns the Flagship app.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Name of the Flagship app (1–64 letters, numbers, hyphens, or underscores).
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? updatedAt,

  /// Email of the actor who last modified the app, or `edge-gateway` for gateway-authenticated changes.
  final pulumi.Input<String?>? updatedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'name': ?name,
      'updatedAt': ?updatedAt,
      'updatedBy': ?updatedBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      updatedBy: pulumi.decodeOptionalInput(
        map['updatedBy'],
        pulumi.decodeString,
      ),
    );
  }
}
