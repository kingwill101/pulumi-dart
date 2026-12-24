// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_version_binding_outbound_param.dart';
import 'get_worker_version_binding_outbound_worker.dart';

class const GetWorkerVersionBindingOutbound({
  /// Pass information from the Dispatch Worker to the Outbound Worker through the parameters.
  required final pulumi.Input<List<GetWorkerVersionBindingOutboundParam>>
  params,

  /// Outbound worker.
  required final pulumi.Input<GetWorkerVersionBindingOutboundWorker> worker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionBindingOutboundParam>,
            List<Map<String, dynamic>>
          >(
            params,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionBindingOutboundParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'worker':
          pulumi.Input.mapInputValue<
            GetWorkerVersionBindingOutboundWorker,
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
          GetWorkerVersionBindingOutboundParam.fromMap,
        ),
      ),
      worker: pulumi.decodeObjectInput(
        map['worker'],
        GetWorkerVersionBindingOutboundWorker.fromMap,
      ),
    );
  }
}
