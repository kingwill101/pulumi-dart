// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference_response.dart';

/// Azure ML WebService Input/Output file
class const AzureMLWebServiceFileResponse({
  /// The relative file path, including container name, in the Azure Blob Storage specified by the LinkedService. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> filePath,

  /// Reference to an Azure Storage LinkedService, where Azure ML WebService Input/Output file located.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filePath': filePath,
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePath: pulumi.decodeInput(map['filePath'], (value) => value),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
    );
  }
}
