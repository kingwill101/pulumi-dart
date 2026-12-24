// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_validation_check_status.dart';

class const BareMetalClusterValidationCheck({
  /// (Output)
  /// Options used for the validation check.
  final pulumi.Input<String?>? options,

  /// (Output)
  /// The scenario when the preflight checks were run..
  final pulumi.Input<String?>? scenario,

  /// (Output)
  /// Specifies the detailed validation check status
  /// Structure is documented below.
  final pulumi.Input<List<BareMetalClusterValidationCheckStatus>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'options': ?options,
      'scenario': ?scenario,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<BareMetalClusterValidationCheckStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalClusterValidationCheckStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      options: pulumi.decodeOptionalInput(map['options'], pulumi.decodeString),
      scenario: pulumi.decodeOptionalInput(
        map['scenario'],
        pulumi.decodeString,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalClusterValidationCheckStatus.fromMap,
        ),
      ),
    );
  }
}
