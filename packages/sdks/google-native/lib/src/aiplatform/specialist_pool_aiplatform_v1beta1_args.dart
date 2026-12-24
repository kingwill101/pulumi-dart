// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_specialist_pool_aiplatform_v1beta1_args_doc}
/// The set of arguments for SpecialistPool.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_specialist_pool_aiplatform_v1beta1_args_doc}
class const SpecialistPoolAiplatformV1beta1Args({
  /// The user-defined name of the SpecialistPool. The name can be up to 128 characters long and can consist of any UTF-8 characters. This field should be unique on project-level.
  required final pulumi.Input<String> displayName,
  final pulumi.Input<String?>? location,

  /// The resource name of the SpecialistPool.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The email addresses of the managers in the SpecialistPool.
  final pulumi.Input<List<String>?>? specialistManagerEmails,

  /// The email addresses of workers in the SpecialistPool.
  final pulumi.Input<List<String>?>? specialistWorkerEmails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'specialistManagerEmails': ?specialistManagerEmails,
      'specialistWorkerEmails': ?specialistWorkerEmails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      specialistManagerEmails: pulumi.decodeOptionalInput(
        map['specialistManagerEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      specialistWorkerEmails: pulumi.decodeOptionalInput(
        map['specialistWorkerEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
