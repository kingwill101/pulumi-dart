// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_resource_requirements_compute_v1.dart';

/// {@template pulumi_compute_v1_license_compute_v1_args_doc}
/// The set of arguments for License.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_license_compute_v1_args_doc}
class const LicenseComputeV1Args({
  /// An optional textual description of the resource; provided by the client when the resource is created.
  final pulumi.Input<String?>? description,

  /// Name of the resource. The name must be 1-63 characters long and comply with RFC1035.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,
  final pulumi.Input<LicenseResourceRequirementsComputeV1?>?
  resourceRequirements,

  /// If false, licenses will not be copied from the source resource when creating an image from a disk, disk from snapshot, or snapshot from disk.
  final pulumi.Input<bool?>? transferable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'project': ?project,
      'requestId': ?requestId,
      'resourceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseResourceRequirementsComputeV1,
            Map<String, dynamic>
          >(resourceRequirements, (value) => value.toMap()),
      'transferable': ?transferable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      resourceRequirements: pulumi.decodeOptionalObjectInput(
        map['resourceRequirements'],
        LicenseResourceRequirementsComputeV1.fromMap,
      ),
      transferable: pulumi.decodeOptionalInput(
        map['transferable'],
        pulumi.decodeBool,
      ),
    );
  }
}
