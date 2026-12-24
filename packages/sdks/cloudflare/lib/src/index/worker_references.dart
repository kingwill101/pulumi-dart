// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_references_dispatch_namespace_outbound.dart';
import 'worker_references_domain.dart';
import 'worker_references_durable_object.dart';
import 'worker_references_queue.dart';
import 'worker_references_worker.dart';

class const WorkerReferences({
  /// Other Workers that reference the Worker as an outbound for a dispatch namespace.
  final pulumi.Input<List<WorkerReferencesDispatchNamespaceOutbound>?>?
  dispatchNamespaceOutbounds,

  /// Custom domains connected to the Worker.
  final pulumi.Input<List<WorkerReferencesDomain>?>? domains,

  /// Other Workers that reference Durable Object classes implemented by the Worker.
  final pulumi.Input<List<WorkerReferencesDurableObject>?>? durableObjects,

  /// Queues that send messages to the Worker.
  final pulumi.Input<List<WorkerReferencesQueue>?>? queues,

  /// Other Workers that reference the Worker using [service bindings](https://developers.cloudflare.com/workers/runtime-apis/bindings/service-bindings/).
  final pulumi.Input<List<WorkerReferencesWorker>?>? workers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dispatchNamespaceOutbounds':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerReferencesDispatchNamespaceOutbound>,
            List<Map<String, dynamic>>
          >(
            dispatchNamespaceOutbounds,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerReferencesDispatchNamespaceOutbound,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domains':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerReferencesDomain>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerReferencesDomain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'durableObjects':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerReferencesDurableObject>,
            List<Map<String, dynamic>>
          >(
            durableObjects,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerReferencesDurableObject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queues':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerReferencesQueue>,
            List<Map<String, dynamic>>
          >(
            queues,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerReferencesQueue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workers':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerReferencesWorker>,
            List<Map<String, dynamic>>
          >(
            workers,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerReferencesWorker,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dispatchNamespaceOutbounds: pulumi.decodeOptionalInput(
        map['dispatchNamespaceOutbounds'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerReferencesDispatchNamespaceOutbound.fromMap,
        ),
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerReferencesDomain.fromMap),
      ),
      durableObjects: pulumi.decodeOptionalInput(
        map['durableObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerReferencesDurableObject.fromMap,
        ),
      ),
      queues: pulumi.decodeOptionalInput(
        map['queues'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerReferencesQueue.fromMap),
      ),
      workers: pulumi.decodeOptionalInput(
        map['workers'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerReferencesWorker.fromMap),
      ),
    );
  }
}
