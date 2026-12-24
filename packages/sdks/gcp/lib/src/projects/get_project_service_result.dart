// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProjectService.
class const GetProjectServiceResult({
  final bool? checkIfServiceHasUsageOnDestroy,
  final String? deletionPolicy,
  final bool? disableDependentServices,
  final bool? disableOnDestroy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? project,
  final String? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkIfServiceHasUsageOnDestroy': ?checkIfServiceHasUsageOnDestroy,
      'deletionPolicy': ?deletionPolicy,
      'disableDependentServices': ?disableDependentServices,
      'disableOnDestroy': ?disableOnDestroy,
      'id': ?id,
      'project': ?project,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkIfServiceHasUsageOnDestroy: pulumi.decodeOptional(
        map['checkIfServiceHasUsageOnDestroy'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disableDependentServices: pulumi.decodeOptional(
        map['disableDependentServices'],
        pulumi.decodeBool,
      ),
      disableOnDestroy: pulumi.decodeOptional(
        map['disableOnDestroy'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
    );
  }
}
