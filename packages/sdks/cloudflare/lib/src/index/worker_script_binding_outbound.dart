// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_script_binding_outbound_param.dart';
import 'worker_script_binding_outbound_worker.dart';

class const WorkerScriptBindingOutbound({
  /// Pass information from the Dispatch Worker to the Outbound Worker through the parameters.
  final pulumi.Input<List<WorkerScriptBindingOutboundParam>?>? params,

  /// Outbound worker.
  final pulumi.Input<WorkerScriptBindingOutboundWorker?>? worker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerScriptBindingOutboundParam>,
            List<Map<String, dynamic>>
          >(
            params,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerScriptBindingOutboundParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'worker':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptBindingOutboundWorker,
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
          WorkerScriptBindingOutboundParam.fromMap,
        ),
      ),
      worker: pulumi.decodeOptionalObjectInput(
        map['worker'],
        WorkerScriptBindingOutboundWorker.fromMap,
      ),
    );
  }
}
