// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';

/// Defines the parameters for the origin group override action.
class const OriginGroupOverrideActionParametersResponse({
  /// defines the OriginGroup that would override the DefaultOriginGroup.
  required final pulumi.Input<ResourceReferenceResponse> originGroup,

  /// Expected value is 'DeliveryRuleOriginGroupOverrideActionParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'originGroup':
          pulumi.Input.mapInputValue<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(originGroup, (value) => value.toMap()),
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originGroup: pulumi.decodeObjectInput(
        map['originGroup'],
        ResourceReferenceResponse.fromMap,
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
