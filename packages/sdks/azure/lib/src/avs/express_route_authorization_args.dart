// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_express_route_authorization_express_route_authorization_args_doc}
/// The set of arguments for ExpressRouteAuthorization.
/// {@endtemplate}
/// {@macro pulumi_avs_express_route_authorization_express_route_authorization_args_doc}
class const ExpressRouteAuthorizationArgs({
  /// The name which should be used for this Azure VMware Solution ExpressRoute Circuit Authorization. Changing this forces a new Azure VMware Solution ExpressRoute Circuit Authorization to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Azure VMware Solution Private Cloud in which to create this Azure VMware Solution ExpressRoute Circuit Authorization. Changing this forces a new Azure VMware Solution ExpressRoute Circuit Authorization to be created.
  required final pulumi.Input<String> privateCloudId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'privateCloudId': privateCloudId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
    );
  }
}
