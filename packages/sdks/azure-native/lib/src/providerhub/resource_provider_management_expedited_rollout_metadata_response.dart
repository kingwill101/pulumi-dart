// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for expedited rollout.
class const ResourceProviderManagementExpeditedRolloutMetadataResponse({
  /// Expedited rollout enabled?
  final pulumi.Input<bool?>? enabled,

  /// Expedited rollout intent.
  final pulumi.Input<String?>? expeditedRolloutIntent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'expeditedRolloutIntent': ?expeditedRolloutIntent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expeditedRolloutIntent: pulumi.decodeOptionalInput(
        map['expeditedRolloutIntent'],
        pulumi.decodeString,
      ),
    );
  }
}
