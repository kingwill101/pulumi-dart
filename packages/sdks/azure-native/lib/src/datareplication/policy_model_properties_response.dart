import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_vto_az_stack_hcipolicy_model_custom_properties_response.dart';
import 'vmware_to_az_stack_hcipolicy_model_custom_properties_response.dart';

/// Policy model properties.
class const PolicyModelPropertiesResponse({
  /// Policy model custom properties.
  required final pulumi.Input<dynamic> customProperties,

  /// Gets or sets the provisioning state of the policy.
  required final pulumi.Input<String> provisioningState,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<PolicyModelPropertiesResponseCustomPropertiesUnion>
  get customPropertiesValue => pulumi
      .decodeUnionInput<PolicyModelPropertiesResponseCustomPropertiesUnion>(
        customProperties,
        PolicyModelPropertiesResponseCustomPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': customProperties,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class PolicyModelPropertiesResponseCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PolicyModelPropertiesResponseCustomPropertiesUnion item => item,
    HyperVToAzStackHCIPolicyModelCustomPropertiesResponse item =>
      PolicyModelPropertiesResponseCustomPropertiesUnionAsHyperVToAzStackHCIPolicyModelCustomPropertiesResponse(
        item,
      ),
    VMwareToAzStackHCIPolicyModelCustomPropertiesResponse item =>
      PolicyModelPropertiesResponseCustomPropertiesUnionAsVMwareToAzStackHCIPolicyModelCustomPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PolicyModelPropertiesResponseCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PolicyModelPropertiesResponseCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'HyperVToAzStackHCI' =>
      PolicyModelPropertiesResponseCustomPropertiesUnionAsHyperVToAzStackHCIPolicyModelCustomPropertiesResponse(
        HyperVToAzStackHCIPolicyModelCustomPropertiesResponse.fromMap(map),
      ),
    'VMwareToAzStackHCI' =>
      PolicyModelPropertiesResponseCustomPropertiesUnionAsVMwareToAzStackHCIPolicyModelCustomPropertiesResponse(
        VMwareToAzStackHCIPolicyModelCustomPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PolicyModelPropertiesResponseCustomPropertiesUnion discriminator',
    ),
  };
}

final class const PolicyModelPropertiesResponseCustomPropertiesUnionAsHyperVToAzStackHCIPolicyModelCustomPropertiesResponse(
  final HyperVToAzStackHCIPolicyModelCustomPropertiesResponse value,
) extends PolicyModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVToAzStackHCI',
    ...value.toMap(),
  };
}

final class const PolicyModelPropertiesResponseCustomPropertiesUnionAsVMwareToAzStackHCIPolicyModelCustomPropertiesResponse(
  final VMwareToAzStackHCIPolicyModelCustomPropertiesResponse value,
) extends PolicyModelPropertiesResponseCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareToAzStackHCI',
    ...value.toMap(),
  };
}
