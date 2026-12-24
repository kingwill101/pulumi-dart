// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_api_shield_discovery_operation_api_shield_discovery_operation_args_doc}
/// The set of arguments for ApiShieldDiscoveryOperation.
/// {@endtemplate}
/// {@macro pulumi_index_api_shield_discovery_operation_api_shield_discovery_operation_args_doc}
class const ApiShieldDiscoveryOperationArgs({
  /// UUID.
  required final pulumi.Input<String> discoveryId,

  /// Mark state of operation in API Discovery
  /// * `review` - Mark operation as for review
  /// * `ignored` - Mark operation as ignored
  /// Available values: "review", "ignored".
  final pulumi.Input<String?>? state,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveryId': discoveryId,
      'state': ?state,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveryId: pulumi.decodeInput(map['discoveryId'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
