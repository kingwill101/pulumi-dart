// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for Create or Update request for GraphAPIComputeServiceResource
class const GraphAPIComputeServiceResourceCreateUpdateProperties({
  /// Instance count for the service.
  final pulumi.Input<int?>? instanceCount,

  /// Instance type for the service.
  final pulumi.Input<dynamic>? instanceSize,

  /// ServiceType for the service.
  /// Expected value is 'GraphAPICompute'.
  required final pulumi.Input<String> serviceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'instanceSize': ?instanceSize,
      'serviceType': serviceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceSize: pulumi.decodeOptionalInput(
        map['instanceSize'],
        (value) => value,
      ),
      serviceType: pulumi.decodeInput(map['serviceType'], pulumi.decodeString),
    );
  }
}
