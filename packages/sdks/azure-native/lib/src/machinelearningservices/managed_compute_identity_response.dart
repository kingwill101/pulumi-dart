// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';

/// Managed compute identity definition.
class const ManagedComputeIdentityResponse({
  /// Monitor compute identity type enum.
  /// Expected value is 'ManagedIdentity'.
  required final pulumi.Input<String> computeIdentityType,

  /// The identity which will be leveraged by the monitoring jobs.
  final pulumi.Input<ManagedServiceIdentityResponse?>? identity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeIdentityType': computeIdentityType,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeIdentityType: pulumi.decodeInput(
        map['computeIdentityType'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
    );
  }
}
