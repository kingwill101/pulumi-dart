// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'east_west_gateway_profile.dart';
import 'private_connect_profile.dart';

/// AppLinkMember connectivity profile.
class const ConnectivityProfile({
  /// East-West gateway profile.
  final pulumi.Input<EastWestGatewayProfile?>? eastWestGateway,

  /// Private connect profile.
  final pulumi.Input<PrivateConnectProfile?>? privateConnect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eastWestGateway':
          ?pulumi.Input.mapOptionalInputValue<
            EastWestGatewayProfile,
            Map<String, dynamic>
          >(eastWestGateway, (value) => value.toMap()),
      'privateConnect':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectProfile,
            Map<String, dynamic>
          >(privateConnect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eastWestGateway: pulumi.decodeOptionalObjectInput(
        map['eastWestGateway'],
        EastWestGatewayProfile.fromMap,
      ),
      privateConnect: pulumi.decodeOptionalObjectInput(
        map['privateConnect'],
        PrivateConnectProfile.fromMap,
      ),
    );
  }
}
