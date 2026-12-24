// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_frontends_eventbus_proto_param_spec_entry_response.dart';

class const EnterpriseCrmFrontendsEventbusProtoParamSpecsMessageResponse({
  required final pulumi.Input<
    List<EnterpriseCrmFrontendsEventbusProtoParamSpecEntryResponse>
  >
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmFrontendsEventbusProtoParamSpecEntryResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmFrontendsEventbusProtoParamSpecEntryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmFrontendsEventbusProtoParamSpecEntryResponse.fromMap,
        ),
      ),
    );
  }
}
