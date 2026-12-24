// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_validation_check_status_result.dart';

class const VMwareClusterValidationCheckStatus({
  /// (Output)
  /// Individual checks which failed as part of the Preflight check execution.
  /// Structure is documented below.
  final pulumi.Input<List<VMwareClusterValidationCheckStatusResult>?>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'results':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMwareClusterValidationCheckStatusResult>,
            List<Map<String, dynamic>>
          >(
            results,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareClusterValidationCheckStatusResult,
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
          VMwareClusterValidationCheckStatusResult.fromMap,
        ),
      ),
    );
  }
}
