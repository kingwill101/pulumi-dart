// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The gateway details.
class const GatewayDetailsResponse({
  /// Uri of the DMTS cluster.
  required final pulumi.Input<String> dmtsClusterUri,

  /// Gateway object id from in the DMTS cluster for the gateway resource.
  required final pulumi.Input<String> gatewayObjectId,

  /// Gateway resource to be associated with the server.
  final pulumi.Input<String?>? gatewayResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dmtsClusterUri': dmtsClusterUri,
      'gatewayObjectId': gatewayObjectId,
      'gatewayResourceId': ?gatewayResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dmtsClusterUri: pulumi.decodeInput(
        map['dmtsClusterUri'],
        pulumi.decodeString,
      ),
      gatewayObjectId: pulumi.decodeInput(
        map['gatewayObjectId'],
        pulumi.decodeString,
      ),
      gatewayResourceId: pulumi.decodeOptionalInput(
        map['gatewayResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
