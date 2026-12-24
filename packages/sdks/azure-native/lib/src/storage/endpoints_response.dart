// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_account_internet_endpoints_response.dart';
import 'storage_account_microsoft_endpoints_response.dart';

/// The URIs that are used to perform a retrieval of a public blob, queue, table, web or dfs object.
class const EndpointsResponse({
  /// Gets the blob endpoint.
  required final pulumi.Input<String> blob,

  /// Gets the dfs endpoint.
  required final pulumi.Input<String> dfs,

  /// Gets the file endpoint.
  required final pulumi.Input<String> file,

  /// Gets the internet routing storage endpoints
  final pulumi.Input<StorageAccountInternetEndpointsResponse?>?
  internetEndpoints,

  /// Gets the microsoft routing storage endpoints.
  final pulumi.Input<StorageAccountMicrosoftEndpointsResponse?>?
  microsoftEndpoints,

  /// Gets the queue endpoint.
  required final pulumi.Input<String> queue,

  /// Gets the table endpoint.
  required final pulumi.Input<String> table,

  /// Gets the web endpoint.
  required final pulumi.Input<String> web,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blob': blob,
      'dfs': dfs,
      'file': file,
      'internetEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            StorageAccountInternetEndpointsResponse,
            Map<String, dynamic>
          >(internetEndpoints, (value) => value.toMap()),
      'microsoftEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            StorageAccountMicrosoftEndpointsResponse,
            Map<String, dynamic>
          >(microsoftEndpoints, (value) => value.toMap()),
      'queue': queue,
      'table': table,
      'web': web,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blob: pulumi.decodeInput(map['blob'], pulumi.decodeString),
      dfs: pulumi.decodeInput(map['dfs'], pulumi.decodeString),
      file: pulumi.decodeInput(map['file'], pulumi.decodeString),
      internetEndpoints: pulumi.decodeOptionalObjectInput(
        map['internetEndpoints'],
        StorageAccountInternetEndpointsResponse.fromMap,
      ),
      microsoftEndpoints: pulumi.decodeOptionalObjectInput(
        map['microsoftEndpoints'],
        StorageAccountMicrosoftEndpointsResponse.fromMap,
      ),
      queue: pulumi.decodeInput(map['queue'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
      web: pulumi.decodeInput(map['web'], pulumi.decodeString),
    );
  }
}
