// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoggerEventhub({
  /// The connection string of an EventHub Namespace.
  ///
  /// &gt; **Note:** At least one of `connectionString` or `endpointUri` must be specified
  final pulumi.Input<String?>? connectionString,

  /// The endpoint address of an EventHub Namespace. Required when `clientId` is set.
  final pulumi.Input<String?>? endpointUri,

  /// The name of an EventHub.
  required final pulumi.Input<String> name,

  /// The Client Id of the User Assigned Identity with the "Azure Event Hubs Data Sender" role to the target EventHub Namespace. Required when `endpointUri` is set. If not specified the System Assigned Identity will be used.
  final pulumi.Input<String?>? userAssignedIdentityClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'endpointUri': ?endpointUri,
      'name': name,
      'userAssignedIdentityClientId': ?userAssignedIdentityClientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      userAssignedIdentityClientId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
