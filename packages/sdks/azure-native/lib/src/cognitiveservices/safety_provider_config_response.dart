// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the source to which safety providers applies.
class const SafetyProviderConfigResponse({
  /// If blocking would occur.
  final pulumi.Input<bool?>? blocking,

  /// Name of RAI Safety Provider.
  final pulumi.Input<String?>? safetyProviderName,

  /// Content source to apply the Content Filters.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blocking': ?blocking,
      'safetyProviderName': ?safetyProviderName,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blocking: pulumi.decodeOptionalInput(map['blocking'], pulumi.decodeBool),
      safetyProviderName: pulumi.decodeOptionalInput(
        map['safetyProviderName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
