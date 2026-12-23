// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'worker_script_binding_outbound_param.dart';
import 'worker_script_binding_outbound_worker.dart';

class WorkerScriptBindingOutbound {
  /// Pass information from the Dispatch Worker to the Outbound Worker through the parameters.
  final pulumi.Input<List<WorkerScriptBindingOutboundParam>?>? params;
  /// Outbound worker.
  final pulumi.Input<WorkerScriptBindingOutboundWorker?>? worker;

  /// Creates a new [WorkerScriptBindingOutbound].
  /// [params] Pass information from the Dispatch Worker to the Outbound Worker through the parameters.
  /// [worker] Outbound worker.
  const WorkerScriptBindingOutbound({
    this.params,
    this.worker,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params': ?pulumi.Input.mapOptionalInputValue<List<WorkerScriptBindingOutboundParam>, List<Map<String, dynamic>>>(params, (value) => pulumi.Input.encodeList<WorkerScriptBindingOutboundParam, Map<String, dynamic>>(value, (value) => value.toMap())),
      'worker': ?pulumi.Input.mapOptionalInputValue<WorkerScriptBindingOutboundWorker, Map<String, dynamic>>(worker, (value) => value.toMap()),
    };
  }

  factory WorkerScriptBindingOutbound.fromMap(Map<String, dynamic> map) {
    return WorkerScriptBindingOutbound(
      params: (() { final guardedValue = map['params']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<WorkerScriptBindingOutboundParam>(guardedValue, (value) => WorkerScriptBindingOutboundParam.fromMap((value as Map).cast<String, dynamic>()))); })(),
      worker: (() { final guardedValue = map['worker']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkerScriptBindingOutboundWorker.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
