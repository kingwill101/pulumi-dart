// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sas_token_information_response.dart';

/// Result data returned by listStorageAccountSasTokens.
class const ListStorageAccountSasTokensResult({
  /// The link (url) to the next page of results.
  final String? nextLink,

  /// The results of the list operation.
  final List<SasTokenInformationResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SasTokenInformationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, SasTokenInformationResponse.fromMap),
      ),
    );
  }
}
