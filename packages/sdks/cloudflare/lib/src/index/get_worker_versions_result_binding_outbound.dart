// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_versions_result_binding_outbound_param.dart';
import 'get_worker_versions_result_binding_outbound_worker.dart';

class const GetWorkerVersionsResultBindingOutbound({
  /// Pass information from the Dispatch Worker to the Outbound Worker through the parameters.
  required final pulumi.Input<List<GetWorkerVersionsResultBindingOutboundParam>>
  params,

  /// Outbound worker.
  required final pulumi.Input<GetWorkerVersionsResultBindingOutboundWorker>
  worker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultBindingOutboundParam>,
            List<Map<String, dynamic>>
          >(
            params,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultBindingOutboundParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'worker':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultBindingOutboundWorker,
            Map<String, dynamic>
          >(worker, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      params: pulumi.decodeInput(
        map['params'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultBindingOutboundParam.fromMap,
        ),
      ),
      worker: pulumi.decodeObjectInput(
        map['worker'],
        GetWorkerVersionsResultBindingOutboundWorker.fromMap,
      ),
    );
  }
}
