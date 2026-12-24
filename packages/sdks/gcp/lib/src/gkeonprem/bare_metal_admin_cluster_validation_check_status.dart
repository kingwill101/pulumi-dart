// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_cluster_validation_check_status_result.dart';

class const BareMetalAdminClusterValidationCheckStatus({
  /// (Output)
  /// Individual checks which failed as part of the Preflight check execution.
  /// Structure is documented below.
  final pulumi.Input<List<BareMetalAdminClusterValidationCheckStatusResult>?>?
  results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'results':
          ?pulumi.Input.mapOptionalInputValue<
            List<BareMetalAdminClusterValidationCheckStatusResult>,
            List<Map<String, dynamic>>
          >(
            results,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalAdminClusterValidationCheckStatusResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      results: pulumi.decodeOptionalInput(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalAdminClusterValidationCheckStatusResult.fromMap,
        ),
      ),
    );
  }
}
