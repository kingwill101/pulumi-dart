// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud Scheduler Trigger configuration
class const GoogleCloudIntegrationsV1alphaCloudSchedulerConfigResponse({
  /// The cron tab of cloud scheduler trigger.
  required final pulumi.Input<String> cronTab,

  /// Optional. When the job was deleted from Pantheon UI, error_message will be populated when Get/List integrations
  required final pulumi.Input<String> errorMessage,

  /// The location where associated cloud scheduler job will be created
  required final pulumi.Input<String> location,

  /// Service account used by Cloud Scheduler to trigger the integration at scheduled time
  required final pulumi.Input<String> serviceAccountEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronTab': cronTab,
      'errorMessage': errorMessage,
      'location': location,
      'serviceAccountEmail': serviceAccountEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronTab: pulumi.decodeInput(map['cronTab'], pulumi.decodeString),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
