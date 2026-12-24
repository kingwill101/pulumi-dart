// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobTransferSpecAzureBlobStorageDataSourceFederatedIdentityConfig({
  /// The client (application) ID of the application with federated credentials.
  required final pulumi.Input<String> clientId,

  /// The client (directory) ID of the application with federated credentials.
  ///
  /// &lt;a name="nestedScheduleStartEndDate"&gt;&lt;/a&gt;The `scheduleStartDate` and `scheduleEndDate` blocks support:
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': clientId, 'tenantId': tenantId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
