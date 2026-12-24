// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BackupPolicy resources.
class const BackupPolicyState({
  /// The total number of volumes assigned by this backup policy.
  final pulumi.Input<int?>? assignedVolumeCount,

  /// Create time of the backup policy. A timestamp in RFC3339 UTC "Zulu" format. Examples: "2023-06-22T09:13:01.617Z".
  final pulumi.Input<String?>? createTime,

  /// Number of daily backups to keep. Note that the minimum daily backup limit is 2.
  final pulumi.Input<int?>? dailyBackupLimit,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// If enabled, make backups automatically according to the schedules.
  /// This will be applied to all volumes that have this policy attached and enforced on volume level.
  final pulumi.Input<bool?>? enabled,

  /// Labels as key value pairs. Example: `{ "owner": "Bob", "department": "finance", "purpose": "testing" }`.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the region for the policy to apply to.
  final pulumi.Input<String?>? location,

  /// Number of monthly backups to keep. Note that the sum of daily, weekly and monthly backups should be greater than 1.
  final pulumi.Input<int?>? monthlyBackupLimit,

  /// The name of the backup policy. Needs to be unique per location.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The state of the backup policy.
  final pulumi.Input<String?>? state,

  /// Number of weekly backups to keep. Note that the sum of daily, weekly and monthly backups should be greater than 1.
  final pulumi.Input<int?>? weeklyBackupLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedVolumeCount': ?assignedVolumeCount,
      'createTime': ?createTime,
      'dailyBackupLimit': ?dailyBackupLimit,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'enabled': ?enabled,
      'labels': ?labels,
      'location': ?location,
      'monthlyBackupLimit': ?monthlyBackupLimit,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'state': ?state,
      'weeklyBackupLimit': ?weeklyBackupLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedVolumeCount: pulumi.decodeOptionalInput(
        map['assignedVolumeCount'],
        pulumi.decodeInt,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dailyBackupLimit: pulumi.decodeOptionalInput(
        map['dailyBackupLimit'],
        pulumi.decodeInt,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      monthlyBackupLimit: pulumi.decodeOptionalInput(
        map['monthlyBackupLimit'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      weeklyBackupLimit: pulumi.decodeOptionalInput(
        map['weeklyBackupLimit'],
        pulumi.decodeInt,
      ),
    );
  }
}
