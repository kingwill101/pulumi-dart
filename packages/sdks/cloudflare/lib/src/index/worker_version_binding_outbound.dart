// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_version_binding_outbound_param.dart';
import 'worker_version_binding_outbound_worker.dart';

class const WorkerVersionBindingOutbound({
  /// Pass information from the Dispatch Worker to the Outbound Worker through the parameters.
  final pulumi.Input<List<WorkerVersionBindingOutboundParam>?>? params,

  /// Outbound worker.
  final pulumi.Input<WorkerVersionBindingOutboundWorker?>? worker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionBindingOutboundParam>,
            List<Map<String, dynamic>>
          >(
            params,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionBindingOutboundParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'worker':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerVersionBindingOutboundWorker,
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
          WorkerVersionBindingOutboundParam.fromMap,
        ),
      ),
      worker: pulumi.decodeOptionalObjectInput(
        map['worker'],
        WorkerVersionBindingOutboundWorker.fromMap,
      ),
    );
  }
}
