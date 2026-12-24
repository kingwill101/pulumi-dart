// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_backend_pool_backend.dart';

class const FrontdoorBackendPool({
  /// A `backend` block as defined below.
  required final pulumi.Input<List<FrontdoorBackendPoolBackend>> backends,

  /// Specifies the name of the `backendPoolHealthProbe` block within this resource to use for this `Backend Pool`.
  required final pulumi.Input<String> healthProbeName,

  /// The ID of the FrontDoor.
  final pulumi.Input<String?>? id,

  /// Specifies the name of the `backendPoolLoadBalancing` block within this resource to use for this `Backend Pool`.
  required final pulumi.Input<String> loadBalancingName,

  /// Specifies the name of the Backend Pool.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backends':
          pulumi.Input.mapInputValue<
            List<FrontdoorBackendPoolBackend>,
            List<Map<String, dynamic>>
          >(
            backends,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorBackendPoolBackend,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthProbeName': healthProbeName,
      'id': ?id,
      'loadBalancingName': loadBalancingName,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backends: pulumi.decodeInput(
        map['backends'],
        (value) =>
            pulumi.decodeObjectList(value, FrontdoorBackendPoolBackend.fromMap),
      ),
      healthProbeName: pulumi.decodeInput(
        map['healthProbeName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadBalancingName: pulumi.decodeInput(
        map['loadBalancingName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
