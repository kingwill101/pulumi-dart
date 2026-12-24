// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_service_principal_get_service_principal_args_doc}
/// Arguments for getServicePrincipal.
/// {@endtemplate}
/// {@macro pulumi_index_get_service_principal_get_service_principal_args_doc}
class const GetServicePrincipalArgs({
  /// The client ID of the application associated with this service principal.
  final pulumi.Input<String?>? clientId,

  /// The display name of the application associated with this service principal.
  final pulumi.Input<String?>? displayName,

  /// The object ID of the service principal.
  ///
  /// &gt; One of `clientId`, `displayName` or `objectId` must be specified.
  final pulumi.Input<String?>? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'displayName': ?displayName,
      'objectId': ?objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
    );
  }
}
