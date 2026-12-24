// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_teardown_task_config_response.dart';

class const EnterpriseCrmEventbusProtoTeardownResponse({
  /// Required.
  required final pulumi.Input<
    List<EnterpriseCrmEventbusProtoTeardownTaskConfigResponse>
  >
  teardownTaskConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'teardownTaskConfigs':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmEventbusProtoTeardownTaskConfigResponse>,
            List<Map<String, dynamic>>
          >(
            teardownTaskConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoTeardownTaskConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      teardownTaskConfigs: pulumi.decodeInput(
        map['teardownTaskConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoTeardownTaskConfigResponse.fromMap,
        ),
      ),
    );
  }
}
