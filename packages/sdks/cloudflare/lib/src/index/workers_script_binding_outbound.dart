// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workers_script_binding_outbound_param.dart';
import 'workers_script_binding_outbound_worker.dart';

class const WorkersScriptBindingOutbound({
  /// Pass information from the Dispatch Worker to the Outbound Worker through the parameters.
  final pulumi.Input<List<WorkersScriptBindingOutboundParam>?>? params,

  /// Outbound worker.
  final pulumi.Input<WorkersScriptBindingOutboundWorker?>? worker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkersScriptBindingOutboundParam>,
            List<Map<String, dynamic>>
          >(
            params,
            (value) =>
                pulumi.Input.encodeList<
                  WorkersScriptBindingOutboundParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'worker':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptBindingOutboundWorker,
            Map<String, dynamic>
          >(worker, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      params: pulumi.decodeOptionalInput(
        map['params'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkersScriptBindingOutboundParam.fromMap,
        ),
      ),
      worker: pulumi.decodeOptionalObjectInput(
        map['worker'],
        WorkersScriptBindingOutboundWorker.fromMap,
      ),
    );
  }
}
