// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_references_dispatch_namespace_outbound.dart';
import 'get_worker_references_domain.dart';
import 'get_worker_references_durable_object.dart';
import 'get_worker_references_queue.dart';
import 'get_worker_references_worker.dart';

class const GetWorkerReferences({
  /// Other Workers that reference the Worker as an outbound for a dispatch namespace.
  required final pulumi.Input<
    List<GetWorkerReferencesDispatchNamespaceOutbound>
  >
  dispatchNamespaceOutbounds,

  /// Custom domains connected to the Worker.
  required final pulumi.Input<List<GetWorkerReferencesDomain>> domains,

  /// Other Workers that reference Durable Object classes implemented by the Worker.
  required final pulumi.Input<List<GetWorkerReferencesDurableObject>>
  durableObjects,

  /// Queues that send messages to the Worker.
  required final pulumi.Input<List<GetWorkerReferencesQueue>> queues,

  /// Other Workers that reference the Worker using [service bindings](https://developers.cloudflare.com/workers/runtime-apis/bindings/service-bindings/).
  required final pulumi.Input<List<GetWorkerReferencesWorker>> workers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dispatchNamespaceOutbounds':
          pulumi.Input.mapInputValue<
            List<GetWorkerReferencesDispatchNamespaceOutbound>,
            List<Map<String, dynamic>>
          >(
            dispatchNamespaceOutbounds,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerReferencesDispatchNamespaceOutbound,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domains':
          pulumi.Input.mapInputValue<
            List<GetWorkerReferencesDomain>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerReferencesDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'durableObjects':
          pulumi.Input.mapInputValue<
            List<GetWorkerReferencesDurableObject>,
            List<Map<String, dynamic>>
          >(
            durableObjects,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerReferencesDurableObject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queues':
          pulumi.Input.mapInputValue<
            List<GetWorkerReferencesQueue>,
            List<Map<String, dynamic>>
          >(
            queues,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerReferencesQueue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workers':
          pulumi.Input.mapInputValue<
            List<GetWorkerReferencesWorker>,
            List<Map<String, dynamic>>
          >(
            workers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerReferencesWorker,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dispatchNamespaceOutbounds: pulumi.decodeInput(
        map['dispatchNamespaceOutbounds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerReferencesDispatchNamespaceOutbound.fromMap,
        ),
      ),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerReferencesDomain.fromMap),
      ),
      durableObjects: pulumi.decodeInput(
        map['durableObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerReferencesDurableObject.fromMap,
        ),
      ),
      queues: pulumi.decodeInput(
        map['queues'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerReferencesQueue.fromMap),
      ),
      workers: pulumi.decodeInput(
        map['workers'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerReferencesWorker.fromMap),
      ),
    );
  }
}
