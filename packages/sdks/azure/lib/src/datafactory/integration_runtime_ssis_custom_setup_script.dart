// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationRuntimeSsisCustomSetupScript({
  /// The blob endpoint for the container which contains a custom setup script that will be run on every node on startup. See [https://docs.microsoft.com/azure/data-factory/how-to-configure-azure-ssis-ir-custom-setup](https://docs.microsoft.com/azure/data-factory/how-to-configure-azure-ssis-ir-custom-setup) for more information.
  required final pulumi.Input<String> blobContainerUri,

  /// A container SAS token that gives access to the files. See [https://docs.microsoft.com/azure/data-factory/how-to-configure-azure-ssis-ir-custom-setup](https://docs.microsoft.com/azure/data-factory/how-to-configure-azure-ssis-ir-custom-setup) for more information.
  required final pulumi.Input<String> sasToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobContainerUri': blobContainerUri,
      'sasToken': sasToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobContainerUri: pulumi.decodeInput(
        map['blobContainerUri'],
        pulumi.decodeString,
      ),
      sasToken: pulumi.decodeInput(map['sasToken'], pulumi.decodeString),
    );
  }
}
