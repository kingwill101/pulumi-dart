// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'east_west_gateway_profile_response.dart';
import 'private_connect_profile_response.dart';

/// AppLinkMember connectivity profile.
class const ConnectivityProfileResponse({
  /// East-West gateway profile.
  final pulumi.Input<EastWestGatewayProfileResponse?>? eastWestGateway,

  /// Private connect profile.
  final pulumi.Input<PrivateConnectProfileResponse?>? privateConnect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eastWestGateway':
          ?pulumi.Input.mapOptionalInputValue<
            EastWestGatewayProfileResponse,
            Map<String, dynamic>
          >(eastWestGateway, (value) => value.toMap()),
      'privateConnect':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectProfileResponse,
            Map<String, dynamic>
          >(privateConnect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eastWestGateway: pulumi.decodeOptionalObjectInput(
        map['eastWestGateway'],
        EastWestGatewayProfileResponse.fromMap,
      ),
      privateConnect: pulumi.decodeOptionalObjectInput(
        map['privateConnect'],
        PrivateConnectProfileResponse.fromMap,
      ),
    );
  }
}
