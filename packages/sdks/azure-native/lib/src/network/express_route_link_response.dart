// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_link_mac_sec_config_response.dart';

/// ExpressRouteLink child resource definition.
class const ExpressRouteLinkResponse({
  /// Administrative state of the physical port.
  final pulumi.Input<String?>? adminState,

  /// Cololocation for ExpressRoute Hybrid Direct.
  required final pulumi.Input<String> coloLocation,

  /// Physical fiber port type.
  required final pulumi.Input<String> connectorType,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of Azure router interface.
  required final pulumi.Input<String> interfaceName,

  /// MacSec configuration.
  final pulumi.Input<ExpressRouteLinkMacSecConfigResponse?>? macSecConfig,

  /// Name of child port resource that is unique among child port resources of the parent.
  final pulumi.Input<String?>? name,

  /// Mapping between physical port to patch panel port.
  required final pulumi.Input<String> patchPanelId,

  /// The provisioning state of the express route link resource.
  required final pulumi.Input<String> provisioningState,

  /// Mapping of physical patch panel to rack.
  required final pulumi.Input<String> rackId,

  /// Name of Azure router associated with physical port.
  required final pulumi.Input<String> routerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminState': ?adminState,
      'coloLocation': coloLocation,
      'connectorType': connectorType,
      'etag': etag,
      'id': ?id,
      'interfaceName': interfaceName,
      'macSecConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteLinkMacSecConfigResponse,
            Map<String, dynamic>
          >(macSecConfig, (value) => value.toMap()),
      'name': ?name,
      'patchPanelId': patchPanelId,
      'provisioningState': provisioningState,
      'rackId': rackId,
      'routerName': routerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminState: pulumi.decodeOptionalInput(
        map['adminState'],
        pulumi.decodeString,
      ),
      coloLocation: pulumi.decodeInput(
        map['coloLocation'],
        pulumi.decodeString,
      ),
      connectorType: pulumi.decodeInput(
        map['connectorType'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interfaceName: pulumi.decodeInput(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      macSecConfig: pulumi.decodeOptionalObjectInput(
        map['macSecConfig'],
        ExpressRouteLinkMacSecConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      patchPanelId: pulumi.decodeInput(
        map['patchPanelId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rackId: pulumi.decodeInput(map['rackId'], pulumi.decodeString),
      routerName: pulumi.decodeInput(map['routerName'], pulumi.decodeString),
    );
  }
}
