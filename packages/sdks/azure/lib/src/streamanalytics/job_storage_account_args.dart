// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_job_storage_account_job_storage_account_args_doc}
/// The set of arguments for JobStorageAccount.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_job_storage_account_job_storage_account_args_doc}
class const JobStorageAccountArgs({
  /// The authentication mode for the Stream Analytics Job's Storage Account. Possible values are `ConnectionString`, and `Msi`.
  required final pulumi.Input<String> authenticationMode,
  final pulumi.Input<String?>? storageAccountKey,
  required final pulumi.Input<String> storageAccountName,

  /// The ID of the Stream Analytics Job. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': authenticationMode,
      'storageAccountKey': ?storageAccountKey,
      'storageAccountName': storageAccountName,
      'streamAnalyticsJobId': streamAnalyticsJobId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      storageAccountKey: pulumi.decodeOptionalInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobId: pulumi.decodeInput(
        map['streamAnalyticsJobId'],
        pulumi.decodeString,
      ),
    );
  }
}
