// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering JobStorageAccount resources.
class const JobStorageAccountState({
  /// The authentication mode for the Stream Analytics Job's Storage Account. Possible values are `ConnectionString`, and `Msi`.
  final pulumi.Input<String?>? authenticationMode,
  final pulumi.Input<String?>? storageAccountKey,
  final pulumi.Input<String?>? storageAccountName,

  /// The ID of the Stream Analytics Job. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? streamAnalyticsJobId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'storageAccountKey': ?storageAccountKey,
      'storageAccountName': ?storageAccountName,
      'streamAnalyticsJobId': ?streamAnalyticsJobId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      storageAccountKey: pulumi.decodeOptionalInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobId: pulumi.decodeOptionalInput(
        map['streamAnalyticsJobId'],
        pulumi.decodeString,
      ),
    );
  }
}
