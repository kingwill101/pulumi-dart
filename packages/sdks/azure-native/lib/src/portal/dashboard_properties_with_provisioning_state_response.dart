// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_lens_response.dart';

/// Dashboard Properties with Provisioning state
class const DashboardPropertiesWithProvisioningStateResponse({
  /// The dashboard lenses.
  final pulumi.Input<List<DashboardLensResponse>?>? lenses,

  /// The dashboard metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lenses':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardLensResponse>,
            List<Map<String, dynamic>>
          >(
            lenses,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardLensResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadata': ?metadata,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lenses: pulumi.decodeOptionalInput(
        map['lenses'],
        (value) =>
            pulumi.decodeObjectList(value, DashboardLensResponse.fromMap),
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
