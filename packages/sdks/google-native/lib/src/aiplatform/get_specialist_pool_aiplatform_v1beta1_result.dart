// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSpecialistPool.
class const GetSpecialistPoolAiplatformV1beta1Result({
  /// The user-defined name of the SpecialistPool. The name can be up to 128 characters long and can consist of any UTF-8 characters. This field should be unique on project-level.
  final String? displayName,

  /// The resource name of the SpecialistPool.
  final String? name,

  /// The resource name of the pending data labeling jobs.
  final List<String>? pendingDataLabelingJobs,

  /// The email addresses of the managers in the SpecialistPool.
  final List<String>? specialistManagerEmails,

  /// The number of managers in this SpecialistPool.
  final int? specialistManagersCount,

  /// The email addresses of workers in the SpecialistPool.
  final List<String>? specialistWorkerEmails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'name': ?name,
      'pendingDataLabelingJobs': ?pendingDataLabelingJobs,
      'specialistManagerEmails': ?specialistManagerEmails,
      'specialistManagersCount': ?specialistManagersCount,
      'specialistWorkerEmails': ?specialistWorkerEmails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pendingDataLabelingJobs: pulumi.decodeOptional(
        map['pendingDataLabelingJobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      specialistManagerEmails: pulumi.decodeOptional(
        map['specialistManagerEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      specialistManagersCount: pulumi.decodeOptional(
        map['specialistManagersCount'],
        pulumi.decodeInt,
      ),
      specialistWorkerEmails: pulumi.decodeOptional(
        map['specialistWorkerEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
