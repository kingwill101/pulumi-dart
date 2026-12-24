import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_vto_az_stack_hcipolicy_model_custom_properties.dart';
import 'vmware_to_az_stack_hcipolicy_model_custom_properties.dart';

/// Policy model properties.
class const PolicyModelProperties({
  /// Policy model custom properties.
  required final pulumi.Input<dynamic> customProperties,
}) {
  /// Typed view of [customProperties].
  pulumi.Output<PolicyModelPropertiesCustomPropertiesUnion>
  get customPropertiesValue =>
      pulumi.decodeUnionInput<PolicyModelPropertiesCustomPropertiesUnion>(
        customProperties,
        PolicyModelPropertiesCustomPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customProperties': customProperties};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class PolicyModelPropertiesCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PolicyModelPropertiesCustomPropertiesUnion item => item,
    HyperVToAzStackHCIPolicyModelCustomProperties item =>
      PolicyModelPropertiesCustomPropertiesUnionAsHyperVToAzStackHCIPolicyModelCustomProperties(
        item,
      ),
    VMwareToAzStackHCIPolicyModelCustomProperties item =>
      PolicyModelPropertiesCustomPropertiesUnionAsVMwareToAzStackHCIPolicyModelCustomProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PolicyModelPropertiesCustomPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PolicyModelPropertiesCustomPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'HyperVToAzStackHCI' =>
      PolicyModelPropertiesCustomPropertiesUnionAsHyperVToAzStackHCIPolicyModelCustomProperties(
        HyperVToAzStackHCIPolicyModelCustomProperties.fromMap(map),
      ),
    'VMwareToAzStackHCI' =>
      PolicyModelPropertiesCustomPropertiesUnionAsVMwareToAzStackHCIPolicyModelCustomProperties(
        VMwareToAzStackHCIPolicyModelCustomProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PolicyModelPropertiesCustomPropertiesUnion discriminator',
    ),
  };
}

final class const PolicyModelPropertiesCustomPropertiesUnionAsHyperVToAzStackHCIPolicyModelCustomProperties(
  final HyperVToAzStackHCIPolicyModelCustomProperties value,
) extends PolicyModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVToAzStackHCI',
    ...value.toMap(),
  };
}

final class const PolicyModelPropertiesCustomPropertiesUnionAsVMwareToAzStackHCIPolicyModelCustomProperties(
  final VMwareToAzStackHCIPolicyModelCustomProperties value,
) extends PolicyModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareToAzStackHCI',
    ...value.toMap(),
  };
}
