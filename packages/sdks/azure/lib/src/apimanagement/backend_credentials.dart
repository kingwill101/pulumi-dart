// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_credentials_authorization.dart';

class const BackendCredentials({
  /// An `authorization` block as defined below.
  final pulumi.Input<BackendCredentialsAuthorization?>? authorization,

  /// A list of client certificate thumbprints to present to the backend host. The certificates must exist within the API Management Service.
  final pulumi.Input<List<String>?>? certificates,

  /// A mapping of header parameters to pass to the backend host. The keys are the header names and the values are a comma separated string of header values. This is converted to a list before being passed to the API.
  final pulumi.Input<Map<String, String>?>? header,

  /// A mapping of query parameters to pass to the backend host. The keys are the query names and the values are a comma separated string of query values. This is converted to a list before being passed to the API.
  final pulumi.Input<Map<String, String>?>? query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            BackendCredentialsAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'certificates': ?certificates,
      'header': ?header,
      'query': ?query,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        BackendCredentialsAuthorization.fromMap,
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      header: pulumi.decodeOptionalInput(
        map['header'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      query: pulumi.decodeOptionalInput(
        map['query'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
