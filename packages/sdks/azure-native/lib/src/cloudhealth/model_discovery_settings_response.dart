// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for automatically discovering entities for the health model.
class const ModelDiscoverySettingsResponse({
  /// Whether to add all recommended signals to the discovered entities.
  required final pulumi.Input<String> addRecommendedSignals,

  /// Which Managed Identity of the health model to use for discovery. Defaults to SystemAssigned, if not set. Can be set to 'SystemAssigned' or to the resource id of a user-assigned managed identity which is linked to the health model.
  final pulumi.Input<String?>? identity,

  /// The scope from which entities should be automatically discovered. For example, the resource id of a Service Group.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addRecommendedSignals': addRecommendedSignals,
      'identity': ?identity,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addRecommendedSignals: pulumi.decodeInput(
        map['addRecommendedSignals'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
