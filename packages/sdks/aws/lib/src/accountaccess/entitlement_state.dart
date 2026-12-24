// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_entitlement.dart';

/// Input properties used for looking up and filtering Entitlement resources.
class const EntitlementState({
  /// ARN of the parent Account Access Application. Forces replacement when changed.
  final pulumi.Input<String?>? applicationArn,

  /// Entitlement configuration. See `entitlement` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<EntitlementEntitlement?>? entitlement,

  /// Service-assigned unique identifier for this Entitlement.
  final pulumi.Input<String?>? entitlementId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': ?applicationArn,
      'entitlement':
          ?pulumi.Input.mapOptionalInputValue<
            EntitlementEntitlement,
            Map<String, dynamic>
          >(entitlement, (value) => value.toMap()),
      'entitlementId': ?entitlementId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeOptionalInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      entitlement: pulumi.decodeOptionalObjectInput(
        map['entitlement'],
        EntitlementEntitlement.fromMap,
      ),
      entitlementId: pulumi.decodeOptionalInput(
        map['entitlementId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
