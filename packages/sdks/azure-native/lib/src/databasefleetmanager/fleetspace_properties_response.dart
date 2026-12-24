// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'main_principal_response.dart';

/// A Fleetspace properties.
class const FleetspacePropertiesResponse({
  /// Maximum number of vCores database fleet manager is allowed to provision in the fleetspace.
  final pulumi.Input<int?>? capacityMax,

  /// Main Microsoft Entra ID principal that has admin access to all databases in the fleetspace.
  final pulumi.Input<MainPrincipalResponse?>? mainPrincipal,

  /// Fleetspace state.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityMax': ?capacityMax,
      'mainPrincipal':
          ?pulumi.Input.mapOptionalInputValue<
            MainPrincipalResponse,
            Map<String, dynamic>
          >(mainPrincipal, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityMax: pulumi.decodeOptionalInput(
        map['capacityMax'],
        pulumi.decodeInt,
      ),
      mainPrincipal: pulumi.decodeOptionalObjectInput(
        map['mainPrincipal'],
        MainPrincipalResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
