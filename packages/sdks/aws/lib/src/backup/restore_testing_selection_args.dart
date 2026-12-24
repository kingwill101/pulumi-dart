// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_testing_selection_protected_resource_conditions.dart';

/// {@template pulumi_backup_restore_testing_selection_restore_testing_selection_args_doc}
/// The set of arguments for RestoreTestingSelection.
/// {@endtemplate}
/// {@macro pulumi_backup_restore_testing_selection_restore_testing_selection_args_doc}
class const RestoreTestingSelectionArgs({
  /// ARN of the IAM role.
  required final pulumi.Input<String> iamRoleArn,

  /// Name of the backup restore testing selection.
  final pulumi.Input<String?>? name,

  /// ARNs for the protected resources.
  final pulumi.Input<List<String>?>? protectedResourceArns,

  /// Conditions for the protected resource. See `protectedResourceConditions` below.
  final pulumi.Input<RestoreTestingSelectionProtectedResourceConditions?>?
  protectedResourceConditions,

  /// Type of the protected resource.
  required final pulumi.Input<String> protectedResourceType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Override certain restore metadata keys. See the complete list of [restore testing inferred metadata](https://docs.aws.amazon.com/aws-backup/latest/devguide/restore-testing-inferred-metadata.html) .
  final pulumi.Input<Map<String, String>?>? restoreMetadataOverrides,

  /// Name of the restore testing plan.
  required final pulumi.Input<String> restoreTestingPlanName,

  /// Amount of hours available to run a validation script on the data. Valid range is `0` to `168`. A value of `0` deletes the restored resource as soon as the restore job completes.
  final pulumi.Input<int?>? validationWindowHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamRoleArn': iamRoleArn,
      'name': ?name,
      'protectedResourceArns': ?protectedResourceArns,
      'protectedResourceConditions':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreTestingSelectionProtectedResourceConditions,
            Map<String, dynamic>
          >(protectedResourceConditions, (value) => value.toMap()),
      'protectedResourceType': protectedResourceType,
      'region': ?region,
      'restoreMetadataOverrides': ?restoreMetadataOverrides,
      'restoreTestingPlanName': restoreTestingPlanName,
      'validationWindowHours': ?validationWindowHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectedResourceArns: pulumi.decodeOptionalInput(
        map['protectedResourceArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protectedResourceConditions: pulumi.decodeOptionalObjectInput(
        map['protectedResourceConditions'],
        RestoreTestingSelectionProtectedResourceConditions.fromMap,
      ),
      protectedResourceType: pulumi.decodeInput(
        map['protectedResourceType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restoreMetadataOverrides: pulumi.decodeOptionalInput(
        map['restoreMetadataOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      restoreTestingPlanName: pulumi.decodeInput(
        map['restoreTestingPlanName'],
        pulumi.decodeString,
      ),
      validationWindowHours: pulumi.decodeOptionalInput(
        map['validationWindowHours'],
        pulumi.decodeInt,
      ),
    );
  }
}
