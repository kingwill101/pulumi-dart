// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capability_response.dart';
import 'hierarchy_response.dart';

/// Context Properties
class const ContextPropertiesResponse({
  /// List of Capabilities
  required final pulumi.Input<List<CapabilityResponse>> capabilities,

  /// List of Hierarchies
  required final pulumi.Input<List<HierarchyResponse>> hierarchies,

  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          pulumi.Input.mapInputValue<
            List<CapabilityResponse>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<
                  CapabilityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hierarchies':
          pulumi.Input.mapInputValue<
            List<HierarchyResponse>,
            List<Map<String, dynamic>>
          >(
            hierarchies,
            (value) =>
                pulumi.Input.encodeList<
                  HierarchyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(value, CapabilityResponse.fromMap),
      ),
      hierarchies: pulumi.decodeInput(
        map['hierarchies'],
        (value) => pulumi.decodeObjectList(value, HierarchyResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
