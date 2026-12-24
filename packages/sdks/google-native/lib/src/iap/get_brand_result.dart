// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBrand.
class const GetBrandResult({
  /// Application name displayed on OAuth consent screen.
  final String? applicationTitle,

  /// Identifier of the brand. NOTE: GCP project number achieves the same brand identification purpose as only one brand per project can be created.
  final String? name,

  /// Whether the brand is only intended for usage inside the G Suite organization only.
  final bool? orgInternalOnly,

  /// Support email displayed on the OAuth consent screen.
  final String? supportEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationTitle': ?applicationTitle,
      'name': ?name,
      'orgInternalOnly': ?orgInternalOnly,
      'supportEmail': ?supportEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationTitle: pulumi.decodeOptional(
        map['applicationTitle'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orgInternalOnly: pulumi.decodeOptional(
        map['orgInternalOnly'],
        pulumi.decodeBool,
      ),
      supportEmail: pulumi.decodeOptional(
        map['supportEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
