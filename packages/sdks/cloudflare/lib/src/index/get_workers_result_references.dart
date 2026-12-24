// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_result_references_dispatch_namespace_outbound.dart';
import 'get_workers_result_references_domain.dart';
import 'get_workers_result_references_durable_object.dart';
import 'get_workers_result_references_queue.dart';
import 'get_workers_result_references_worker.dart';

class const GetWorkersResultReferences({
  /// Other Workers that reference the Worker as an outbound for a dispatch namespace.
  required final pulumi.Input<
    List<GetWorkersResultReferencesDispatchNamespaceOutbound>
  >
  dispatchNamespaceOutbounds,

  /// Custom domains connected to the Worker.
  required final pulumi.Input<List<GetWorkersResultReferencesDomain>> domains,

  /// Other Workers that reference Durable Object classes implemented by the Worker.
  required final pulumi.Input<List<GetWorkersResultReferencesDurableObject>>
  durableObjects,

  /// Queues that send messages to the Worker.
  required final pulumi.Input<List<GetWorkersResultReferencesQueue>> queues,

  /// Other Workers that reference the Worker using [service bindings](https://developers.cloudflare.com/workers/runtime-apis/bindings/service-bindings/).
  required final pulumi.Input<List<GetWorkersResultReferencesWorker>> workers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dispatchNamespaceOutbounds':
          pulumi.Input.mapInputValue<
            List<GetWorkersResultReferencesDispatchNamespaceOutbound>,
            List<Map<String, dynamic>>
          >(
            dispatchNamespaceOutbounds,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersResultReferencesDispatchNamespaceOutbound,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domains':
          pulumi.Input.mapInputValue<
            List<GetWorkersResultReferencesDomain>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersResultReferencesDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'durableObjects':
          pulumi.Input.mapInputValue<
            List<GetWorkersResultReferencesDurableObject>,
            List<Map<String, dynamic>>
          >(
            durableObjects,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersResultReferencesDurableObject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queues':
          pulumi.Input.mapInputValue<
            List<GetWorkersResultReferencesQueue>,
            List<Map<String, dynamic>>
          >(
            queues,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersResultReferencesQueue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workers':
          pulumi.Input.mapInputValue<
            List<GetWorkersResultReferencesWorker>,
            List<Map<String, dynamic>>
          >(
            workers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersResultReferencesWorker,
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
          GetWorkersResultReferencesDispatchNamespaceOutbound.fromMap,
        ),
      ),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersResultReferencesDomain.fromMap,
        ),
      ),
      durableObjects: pulumi.decodeInput(
        map['durableObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersResultReferencesDurableObject.fromMap,
        ),
      ),
      queues: pulumi.decodeInput(
        map['queues'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersResultReferencesQueue.fromMap,
        ),
      ),
      workers: pulumi.decodeInput(
        map['workers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersResultReferencesWorker.fromMap,
        ),
      ),
    );
  }
}
