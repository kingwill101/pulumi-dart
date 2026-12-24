// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_authorization_header_credentials_response.dart';

/// Details of the Credentials used to connect to Backend.
class const BackendCredentialsContractResponse({
  /// Authorization header authentication
  final pulumi.Input<BackendAuthorizationHeaderCredentialsResponse?>?
  authorization,

  /// List of Client Certificate Thumbprints. Will be ignored if certificatesIds are provided.
  final pulumi.Input<List<String>?>? certificate,

  /// List of Client Certificate Ids.
  final pulumi.Input<List<String>?>? certificateIds,

  /// Header Parameter description.
  final pulumi.Input<Map<String, List<String>>?>? header,

  /// Query Parameter description.
  final pulumi.Input<Map<String, List<String>>?>? query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            BackendAuthorizationHeaderCredentialsResponse,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'certificate': ?certificate,
      'certificateIds': ?certificateIds,
      'header': ?header,
      'query': ?query,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        BackendAuthorizationHeaderCredentialsResponse.fromMap,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certificateIds: pulumi.decodeOptionalInput(
        map['certificateIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      header: pulumi.decodeOptionalInput(
        map['header'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      query: pulumi.decodeOptionalInput(
        map['query'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
