// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure OpenAI blocklist config.
class const RaiBlocklistConfigResponse({
  /// If blocking would occur.
  final pulumi.Input<bool?>? blocking,

  /// Name of ContentFilter.
  final pulumi.Input<String?>? blocklistName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blocking': ?blocking,
      'blocklistName': ?blocklistName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blocking: pulumi.decodeOptionalInput(map['blocking'], pulumi.decodeBool),
      blocklistName: pulumi.decodeOptionalInput(
        map['blocklistName'],
        pulumi.decodeString,
      ),
    );
  }
}
