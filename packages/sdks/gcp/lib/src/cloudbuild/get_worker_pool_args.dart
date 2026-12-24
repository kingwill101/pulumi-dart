// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudbuild_get_worker_pool_get_worker_pool_args_doc}
/// Arguments for getWorkerPool.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_get_worker_pool_get_worker_pool_args_doc}
class const GetWorkerPoolArgs({
  /// The Cloud Build location for the worker pool.
  required final pulumi.Input<String> location,

  /// User-defined name of the worker pool.
  required final pulumi.Input<String> name,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  ///
  /// - - -
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'name': name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
